.PHONY: install test test-integ test-docker

install:
	gem install bundler:2.1.2; bundle install

test:
	bundle exec rake

test-integ: test

version ?= ruby:latest
COMPOSE := $(shell docker compose version >/dev/null 2>&1 && echo "docker compose" || echo "docker-compose")
test-docker:
	version=$(version) $(COMPOSE) -f mock-server/docker-compose.yml up --build --force-recreate \
		--abort-on-container-exit --exit-code-from helper-runner --remove-orphans; \
	status=$$?; version=$(version) $(COMPOSE) -f mock-server/docker-compose.yml down --remove-orphans; exit $$status
