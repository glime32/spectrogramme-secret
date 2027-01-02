CC ?= cc
CFLAGS ?= -O2 -Wall -Wextra -std=c11
PREFIX ?= /usr/local
BINDIR ?= $(PREFIX)/bin

spectro: spectro.c
	$(CC) $(CPPFLAGS) $(CFLAGS) $(LDFLAGS) -o $@ $< -lm

install: spectro
	install -Dm755 spectro $(DESTDIR)$(BINDIR)/spectro

test: spectro
	./tests.sh

clean:
	rm -f spectro

.PHONY: install test clean
