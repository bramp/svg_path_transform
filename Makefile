.PHONY: all install format format-check analyze test test-chrome test-ci fix upgrade pub-outdated clean

all: format-check analyze test

install:
	dart pub get

format:
	dart format .

format-check:
	dart format --output=none --set-exit-if-changed .

analyze:
	dart analyze --fatal-infos .

test:
	dart test

test-chrome:
	dart test -p chrome

test-ci: format-check analyze
	dart test --reporter=compact
	dart test -p chrome --reporter=compact

fix:
	dart fix --apply
	dart format .

pub-outdated:
	dart pub outdated

upgrade:
	dart pub upgrade --major-versions --tighten

clean:
	rm -rf .dart_tool/
