// SPDX-License-Identifier: GPL-2.0-only
/*
 * Minimal PWM flashlight LED driver for OrangeFox recovery on breeze (6.6 kernel).
 * Exposes /sys/class/leds/flashlight for QTI camera-flash PWM nodes.
 */

#include <linux/delay.h>
#include <linux/err.h>
#include <linux/leds.h>
#include <linux/math64.h>
#include <linux/module.h>
#include <linux/mutex.h>
#include <linux/of.h>
#include <linux/pinctrl/consumer.h>
#include <linux/platform_device.h>
#include <linux/pwm.h>

#define FOX_FLASH_PWM_PERIOD_NS	50000
#define FOX_FLASH_TORCH_DUTY_PCT	35

struct fox_flash_led {
	struct led_classdev cdev;
	struct pwm_device *pwm;
	struct pinctrl *pinctrl;
	struct pinctrl_state *torch_on;
	struct pinctrl_state *torch_off;
	struct mutex lock;
};

static int fox_flash_apply_pwm(struct pwm_device *pwm, bool enable, u32 duty_pct)
{
	struct pwm_state state;
	int rc;

	pwm_init_state(pwm, &state);
	if (!state.period)
		state.period = FOX_FLASH_PWM_PERIOD_NS;

	if (!enable || duty_pct == 0) {
		state.duty_cycle = 0;
		state.enabled = false;
		return pwm_apply_might_sleep(pwm, &state);
	}

	/* Brief 100% duty kick required by PMIC PWM flash IC before torch PWM */
	state.enabled = true;
	state.duty_cycle = state.period;
	rc = pwm_apply_might_sleep(pwm, &state);
	if (rc)
		return rc;

	usleep_range(5000, 5100);

	state.duty_cycle = div_u64(state.period * duty_pct, 100);
	return pwm_apply_might_sleep(pwm, &state);
}

static int fox_flash_brightness_set(struct led_classdev *led_cdev,
				    enum led_brightness brightness)
{
	struct fox_flash_led *led = container_of(led_cdev, struct fox_flash_led, cdev);
	int rc;

	mutex_lock(&led->lock);
	if (brightness == LED_OFF) {
		if (!IS_ERR_OR_NULL(led->torch_off))
			pinctrl_select_state(led->pinctrl, led->torch_off);
		rc = fox_flash_apply_pwm(led->pwm, false, 0);
	} else {
		if (!IS_ERR_OR_NULL(led->torch_on))
			pinctrl_select_state(led->pinctrl, led->torch_on);
		rc = fox_flash_apply_pwm(led->pwm, true, FOX_FLASH_TORCH_DUTY_PCT);
	}
	mutex_unlock(&led->lock);

	return rc;
}

static int fox_flash_probe(struct platform_device *pdev)
{
	struct fox_flash_led *led;
	int rc;

	if (!of_find_property(pdev->dev.of_node, "pwms", NULL))
		return -ENODEV;

	led = devm_kzalloc(&pdev->dev, sizeof(*led), GFP_KERNEL);
	if (!led)
		return -ENOMEM;

	mutex_init(&led->lock);

	led->pwm = devm_pwm_get(&pdev->dev, NULL);
	if (IS_ERR(led->pwm))
		return dev_err_probe(&pdev->dev, PTR_ERR(led->pwm),
				     "failed to get flash pwm\n");

	led->pinctrl = devm_pinctrl_get(&pdev->dev);
	if (!IS_ERR_OR_NULL(led->pinctrl)) {
		led->torch_on = pinctrl_lookup_state(led->pinctrl, "cam_torch_on");
		led->torch_off = pinctrl_lookup_state(led->pinctrl, "cam_torch_off");
	}

	led->cdev.name = "flashlight";
	led->cdev.max_brightness = 1;
	led->cdev.brightness = LED_OFF;
	led->cdev.brightness_set_blocking = fox_flash_brightness_set;

	platform_set_drvdata(pdev, led);

	rc = fox_flash_apply_pwm(led->pwm, false, 0);
	if (rc)
		dev_warn(&pdev->dev, "initial pwm disable failed: %d\n", rc);

	rc = devm_led_classdev_register(&pdev->dev, &led->cdev);
	if (rc)
		return dev_err_probe(&pdev->dev, rc,
				     "failed to register flashlight led\n");

	dev_info(&pdev->dev, "registered OrangeFox PWM flashlight\n");
	return 0;
}

static void fox_flash_remove(struct platform_device *pdev)
{
	struct fox_flash_led *led = platform_get_drvdata(pdev);

	if (led) {
		mutex_lock(&led->lock);
		fox_flash_apply_pwm(led->pwm, false, 0);
		mutex_unlock(&led->lock);
	}
}

static const struct of_device_id fox_flash_of_match[] = {
	{ .compatible = "qcom,camera-flash" },
	{}
};
MODULE_DEVICE_TABLE(of, fox_flash_of_match);

static struct platform_driver fox_flash_driver = {
	.probe = fox_flash_probe,
	.remove_new = fox_flash_remove,
	.driver = {
		.name = "fox-flash",
		.of_match_table = fox_flash_of_match,
	},
};

module_platform_driver(fox_flash_driver);

MODULE_DESCRIPTION("OrangeFox PWM Flashlight Driver");
MODULE_LICENSE("GPL v2");
