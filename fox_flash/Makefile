obj-m := fox_flash.o

KDIR ?= /home/wandererdev/crDroid/out/target/product/breeze/obj/KERNEL_OBJ

all:
	$(MAKE) -C $(KDIR) M=$(PWD) modules

clean:
	$(MAKE) -C $(KDIR) M=$(PWD) clean
