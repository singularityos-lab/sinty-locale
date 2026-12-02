BIN := sinty-locale
DAEMON := sinty-localed
PREFIX ?= /usr
FOUNDATION ?= foundation
OUT ?= build
FOUNDATIONC ?= foundationc

.PHONY: all build test check install clean

all: build

build:
	$(FOUNDATION) build . -o $(OUT)

test:
	$(FOUNDATION) test .

check:
	$(FOUNDATIONC) format --check core && $(FOUNDATIONC) lint core
	$(FOUNDATIONC) format --check sinty-locale && $(FOUNDATIONC) lint sinty-locale
	$(FOUNDATIONC) format --check sinty-localed && $(FOUNDATIONC) lint sinty-localed

install: build
	install -Dm755 $(OUT)/$(BIN) $(DESTDIR)$(PREFIX)/bin/$(BIN)
	install -Dm755 $(OUT)/$(DAEMON) $(DESTDIR)$(PREFIX)/libexec/$(DAEMON)
	install -Dm644 packaging/org.freedesktop.locale1.conf $(DESTDIR)$(PREFIX)/share/dbus-1/system.d/org.freedesktop.locale1.conf
	install -Dm644 packaging/org.freedesktop.locale1.service $(DESTDIR)$(PREFIX)/share/dbus-1/system-services/org.freedesktop.locale1.service
	install -Dm644 packaging/sinty-localed.service $(DESTDIR)$(PREFIX)/lib/systemd/system/sinty-localed.service

clean:
	rm -rf $(OUT)
