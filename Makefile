CROSS_COMPILE ?= riscv64-none-elf-
CC = $(CROSS_COMPILE)gcc
OD = $(CROSS_COMPILE)objdump
OC = $(CROSS_COMPILE)objcopy
SZ = $(CROSS_COMPILE)size

CFLAGS += \
	-march=rv32imac_zicsr_zifencei -mabi=ilp32 \
	-nostdlib -nostartfiles -static -ggdb \
	-T Link.ld

fw: clean
	$(CC) $(CFLAGS) FORTH.S -o fw.elf
	$(OD) -a -x -s -D fw.elf > fw.dis
	$(OC) -O ihex fw.elf fw.hex
	$(OC) -O srec fw.elf fw.srec
	$(OC) -O binary fw.elf fw.bin
	$(SZ) fw.elf

clean:
	rm -vf *.elf *.bin *.out *.dis *.map *.hex *.o

flash: fw
	wlink erase
	wlink flash fw.hex

ocd:
	openocd -f interface/wlink.cfg -f target/wch-riscv.cfg
