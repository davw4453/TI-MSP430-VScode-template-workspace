# Toolchain paths (Fedora dnf installation)
AS = /usr/ti/msp430-gcc/bin/msp430-elf-as
CC = /usr/ti/msp430-gcc/bin/msp430-elf-gcc
OBJCOPY = /usr/ti/msp430-gcc/bin/msp430-elf-objcopy
SIZE = /usr/ti/msp430-gcc/bin/msp430-elf-size
MSPDEBUG = mspdebug

# MCU configuration
MCU = msp430g2553

# Directories
ASM_DIR = asm
SRC_DIR = src
BUILD_DIR = build

# Linker script
LINKER_SCRIPT = msp430g2553.ld

# Assembly source files
ASM_SRCS = $(wildcard $(ASM_DIR)/*.s $(ASM_DIR)/*.S)

# Object files
ASM_OBJS = $(ASM_SRCS:$(ASM_DIR)/%.s=$(BUILD_DIR)/%.o)
ASM_OBJS := $(ASM_OBJS:$(ASM_DIR)/%.S=$(BUILD_DIR)/%.o)

# C source files
C_SRCS = $(wildcard $(SRC_DIR)/*.c)
C_OBJS = $(C_SRCS:$(SRC_DIR)/%.c=$(BUILD_DIR)/%.o)

# Flags - CORRECTED SYNTAX
ASFLAGS = -mcpu=430
INCLUDE_PATH = /usr/ti/msp430-gcc/include
CCFLAGS = -mmcu=$(MCU) -I$(INCLUDE_PATH)
LDFLAGS = -mmcu=$(MCU) -T $(LINKER_SCRIPT) -nostdlib

# Debug flags
ASFLAGS_DEBUG = $(ASFLAGS) -g
CCFLAGS_DEBUG = -mmcu=$(MCU) -g -I$(INCLUDE_PATH) -O0
LDFLAGS_DEBUG = $(LDFLAGS) -g 

# Targets
TARGET = $(BUILD_DIR)/program.elf

# Debug target
DEBUG_TARGET = $(BUILD_DIR)/program-debug.elf
DEBUG_ASM_OBJS = $(ASM_SRCS:$(ASM_DIR)/%.s=$(BUILD_DIR)/%-debug.o)
DEBUG_ASM_OBJS := $(DEBUG_ASM_OBJS:$(ASM_DIR)/%.S=$(BUILD_DIR)/%-debug.o)
DEBUG_C_OBJS = $(C_SRCS:$(SRC_DIR)/%.c=$(BUILD_DIR)/%-debug.o)

# Rules
all: $(TARGET)

$(TARGET): $(ASM_OBJS) $(C_OBJS) $(LINKER_SCRIPT)
	@mkdir -p $(@D)
	$(CC) $(LDFLAGS) -o $@ $(ASM_OBJS) $(C_OBJS)
	$(SIZE) $@

# Debug target rules
debug: $(DEBUG_TARGET)

$(DEBUG_TARGET): $(DEBUG_ASM_OBJS) $(DEBUG_C_OBJS) $(LINKER_SCRIPT)
	@mkdir -p $(@D)
	$(CC) $(LDFLAGS_DEBUG) -o $@ $(DEBUG_ASM_OBJS) $(DEBUG_C_OBJS)
	$(SIZE) $@

# Assemble pure assembly files (.s extension)
$(BUILD_DIR)/%.o: $(ASM_DIR)/%.s
	@mkdir -p $(@D)
	$(AS) $(ASFLAGS) -o $@ $<

# Preprocess and assemble assembly files (.S extension)
$(BUILD_DIR)/%.o: $(ASM_DIR)/%.S
	@mkdir -p $(@D)
	$(CC) $(CCFLAGS) -E -x assembler-with-cpp $< | $(AS) $(ASFLAGS) -o $@ -

$(BUILD_DIR)/%-debug.o: $(ASM_DIR)/%.s
	@mkdir -p $(@D)
	$(AS) $(ASFLAGS_DEBUG) -o $@ $<

$(BUILD_DIR)/%-debug.o: $(ASM_DIR)/%.S
	@mkdir -p $(@D)
	$(CC) $(CCFLAGS_DEBUG) -E -x assembler-with-cpp $< | $(AS) $(ASFLAGS_DEBUG) -o $@ -

# Compile C source files
$(BUILD_DIR)/%.o: $(SRC_DIR)/%.c
	@mkdir -p $(@D)
	$(CC) $(CCFLAGS) -c -o $@ $<

$(BUILD_DIR)/%-debug.o: $(SRC_DIR)/%.c
	@mkdir -p $(@D)
	$(CC) $(CCFLAGS_DEBUG) -c -o $@ $<

flash: $(TARGET)
	$(MSPDEBUG) tilib "prog $(TARGET)"

clean:
	rm -rf $(BUILD_DIR)

.PHONY: all clean flash debug