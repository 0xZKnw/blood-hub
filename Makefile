BLOOD ?= $(HOME)/.blood/bin/blood

.PHONY: all check test test-debug lint clean

all: check test

check:
	$(BLOOD) check hub

test:
	$(BLOOD) test hub --release

test-debug:
	$(BLOOD) test hub

lint:
	$(BLOOD) lint hub

clean:
	rm -rf .blood hub/.blood
