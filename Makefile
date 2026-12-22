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
	@$(MAESTRO) check-syntax .maestro/*.yaml .maestro/subflows/*.yaml

doctor: check
	@xcrun --find simctl >/dev/null 2>&1 || { echo "Потрібен повний Xcode. Див. README.md."; exit 1; }
	@xcrun simctl list devices booted | grep 'iPhone.*(Booted)' || { echo "Запустіть симулятор iPhone."; exit 1; }

test: doctor
	@$(MAESTRO) --platform ios test $(FLOW)

.PHONY: app practice
app: doctor
	xcodebuild -project Cinema.xcodeproj -scheme Cinema -configuration Debug -sdk iphonesimulator -destination 'generic/platform=iOS Simulator' -derivedDataPath .build build
	xcrun simctl install booted .build/Build/Products/Debug-iphonesimulator/Cinema.app
	xcrun simctl launch booted ua.practice.cinema

practice: app
	@$(MAESTRO) --platform ios test .maestro/cinema.yaml

.PHONY: smoke regression player cinema
smoke: TAGS := --include-tags=smoke
regression: TAGS := --include-tags=smoke,regression
player: TAGS := --include-tags=player
smoke regression player cinema: app
	@mkdir -p reports
	@$(MAESTRO) --platform ios test $(TAGS) --format JUNIT --output reports/$@.xml .maestro/cinema*.yaml
