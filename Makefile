# =============================
# Toolchain
# =============================
CROSS_COMPILE = aarch64-linux-gnu-
CC      = $(CROSS_COMPILE)gcc
LD      = $(CROSS_COMPILE)ld
OBJCOPY = $(CROSS_COMPILE)objcopy

# =============================
# Flags
# =============================
CFLAGS  = -Wall -Wextra -O0 \
		  -mgeneral-regs-only \
          -ffreestanding -nostdlib -nostartfiles \
          -mgeneral-regs-only \
          -I.

LDFLAGS = -T linker.ld -nostdlib

# =============================
# Files
# =============================
SRCS_C  = kernel.c uart.c
SRCS_S  = _start.S
OBJS    = $(SRCS_C:.c=.o) $(SRCS_S:.S=.o)

TARGET  = kernel.elf
IMAGE  = kernel8.img

# =============================
# Default target
# =============================
all: $(IMAGE)

# =============================
# Compile rules
# =============================
%.o: %.c
	$(CC) $(CFLAGS) -c $< -o $@

%.o: %.S
	$(CC) $(CFLAGS) -c $< -o $@

# =============================
# Link
# =============================
$(TARGET): $(OBJS)
	$(LD) $(LDFLAGS) -o $@ $^

# =============================
# ELF -> IMAGE
# =============================
$(IMAGE): $(TARGET)
	$(OBJCOPY) -O binary $< $@

# =============================
# Run in QEMU
# =============================
run: $(IMAGE)
	qemu-system-aarch64 \
		-M virt \
		-cpu cortex-a53 \
		-nographic \
		-kernel $(IMAGE)

# =============================
# Clean
# =============================
clean:
	rm -f *.o $(TARGET) $(IMAGE)
