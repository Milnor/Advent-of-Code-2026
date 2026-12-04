AS := gcc
AS_FLAGS := -W -g

SRC_DIR := src
OUT_DIR := bin

TARGET := aoc26

.PHONY: all clean

all: $(OUT_DIR)/$(TARGET)

$(OUT_DIR)/$(TARGET): $(SRC_DIR)/harness.c $(SRC_DIR)/main.s
	mkdir -p $(OUT_DIR)
	$(AS) $^ $(AS_FLAGS) -Wl,-Map=$(OUT_DIR)/aoc.map -o $@

clean:
	rm -f $(OUT_DIR)/*
