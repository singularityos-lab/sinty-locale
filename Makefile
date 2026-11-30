BIN := sinty-locale
DAEMON := sinty-localed
PREFIX ?= /usr
FOUNDATION ?= foundation
FOUNDATIONC ?= foundationc

.PHONY: all build test check install clean

all: build

build:
	$(FOUNDATION) build cli -o $(BIN)
	$(FOUNDATION) build . -o $(DAEMON)

test:
	cd core && $(FOUNDATION) test .

check:
	$(FOUNDATIONC) format --check . && $(FOUNDATIONC) lint .
	cd core && $(FOUNDATIONC) format --check . && $(FOUNDATIONC) lint .
	cd cli && $(FOUNDATIONC) format --check . && $(FOUNDATIONC) lint .

install: build
	install -Dm755 $(BIN) $(DESTDIR)$(PREFIX)/bin/$(BIN)
	install -Dm755 $(DAEMON) $(DESTDIR)$(PREFIX)/libexec/$(DAEMON)
	install -Dm644 packaging/org.freedesktop.locale1.conf $(DESTDIR)$(PREFIX)/share/dbus-1/system.d/org.freedesktop.locale1.conf
	install -Dm644 packaging/org.freedesktop.locale1.service $(DESTDIR)$(PREFIX)/share/dbus-1/system-services/org.freedesktop.locale1.service
	install -Dm644 packaging/sinty-localed.service $(DESTDIR)$(PREFIX)/lib/systemd/system/sinty-localed.service

clean:
	rm -f $(BIN) $(DAEMON)
