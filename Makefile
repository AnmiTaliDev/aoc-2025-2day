# SPDX-FileCopyrightText: AnmiTaliDev <anmitalidev@nuros.org>
# SPDX-License-Identifier: BSD-2-Clause

NASM    = nasm
LD      = ld
NASMFLAGS = -f elf64
LDFLAGS   = -m elf_x86_64 --no-dynamic-linker

BIN     = aoc2025-day2
SRCDIR  = src
OBJDIR  = obj

SRCS    = $(SRCDIR)/main.asm $(SRCDIR)/solve.asm
OBJS    = $(SRCS:$(SRCDIR)/%.asm=$(OBJDIR)/%.o)

.PHONY: all clean

all: $(BIN)

$(BIN): $(OBJS)
	$(LD) $(LDFLAGS) -o $@ $^

$(OBJDIR)/%.o: $(SRCDIR)/%.asm | $(OBJDIR)
	$(NASM) $(NASMFLAGS) -o $@ $<

$(OBJDIR):
	mkdir -p $(OBJDIR)

clean:
	rm -rf $(OBJDIR) $(BIN)
