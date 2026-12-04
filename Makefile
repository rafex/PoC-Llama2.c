SHELL := /usr/bin/env bash
.DEFAULT_GOAL := help

PREFIX ?= /opt/llama2.c
VERSION ?= $(shell date +%Y.%m.%d)-$(shell uname -m)
SOURCE := build/llama2.c
BUILD := build-out
INSTALL := $(PREFIX)/versions/$(VERSION)

.PHONY: help compile install install-list check clean
help:
	@printf '%s\n' 'llama2.c project tasks' '  make compile      Build upstream C inference binaries' '  make install      Install versioned binaries under $(PREFIX)' '  make install-list List installed versions' '  make clean        Remove local build outputs'

compile:
	@test -f $(SOURCE)/Makefile || { echo 'Run just fetch first' >&2; exit 1; }
	@mkdir -p $(BUILD)
	@$(MAKE) -C $(SOURCE) run CC="$${CC:-gcc}" CFLAGS="-O3 -march=native" 
	@mkdir -p $(BUILD)/bin
	@install -m 0755 $(SOURCE)/run $(BUILD)/bin/llama2-run
	@install -m 0755 $(SOURCE)/runq $(BUILD)/bin/llama2-runq

install: compile
	@sudo install -d $(INSTALL)/bin
	@sudo install -m 0755 $(BUILD)/bin/* $(INSTALL)/bin/
	@sudo ln -sfn $(INSTALL) $(PREFIX)/current
	@sudo ln -sfn $(PREFIX)/current/bin/llama2-run /usr/local/bin/llama2-run
	@sudo ln -sfn $(PREFIX)/current/bin/llama2-runq /usr/local/bin/llama2-runq

install-list:
	@find $(PREFIX)/versions -mindepth 1 -maxdepth 1 -type d -printf '%f\n' 2>/dev/null | sort -V || true
	@readlink $(PREFIX)/current 2>/dev/null || true

check:
	@test -x $(PREFIX)/current/bin/llama2-run
	@$(PREFIX)/current/bin/llama2-run 2>&1 | head -2 || true

clean:
	@rm -rf $(BUILD) $(SOURCE)/run $(SOURCE)/runq
