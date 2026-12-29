STOW ?= stow
TARGET ?= $(HOME)
STOW_DIR := $(abspath $(dir $(lastword $(MAKEFILE_LIST))))
STOW_FLAGS = --no-folding --dir="$(STOW_DIR)" --target="$(TARGET)"

.PHONY: preview apply restow remove

preview:
	$(STOW) $(STOW_FLAGS) --simulate --verbose=2 common

apply:
	$(STOW) $(STOW_FLAGS) common

restow:
	$(STOW) $(STOW_FLAGS) --restow common

remove:
	$(STOW) $(STOW_FLAGS) --delete common
