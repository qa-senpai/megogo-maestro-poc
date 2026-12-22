SHELL := /bin/bash
MAESTRO := .tools/maestro/bin/maestro
FLOW := .maestro/ios-settings.yaml
export JAVA_HOME := $(shell bash scripts/java-home.sh)
export JAVA_OPTS := $(JAVA_OPTS) -Duser.home="$(CURDIR)/.tools"
export MAESTRO_CLI_NO_ANALYTICS := 1
export MAESTRO_CLI_ANALYSIS_NOTIFICATION_DISABLED := true

.PHONY: setup check doctor test

setup:
	@test -x "$(JAVA_HOME)/bin/java" || brew install openjdk@21
	@bash scripts/setup.sh
	@$(MAESTRO) --version

check: setup
	@$(MAESTRO) check-syntax $(FLOW)

doctor: check
	@xcrun --find simctl >/dev/null 2>&1 || { echo "Потрібен повний Xcode. Див. README.md."; exit 1; }
	@xcrun simctl list devices booted | grep 'iPhone.*(Booted)' || { echo "Запустіть симулятор iPhone."; exit 1; }

test: doctor
	@$(MAESTRO) --platform ios test $(FLOW)
