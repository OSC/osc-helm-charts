ROOT_DIR = $(shell dirname $(realpath $(firstword $(MAKEFILE_LIST))))
VERSION = 9-osc-r0
TAG = docker-registry.osc.edu/kubernetes/rancher/local-path-helper:$(VERSION)

build:
	docker build --platform linux/amd64 --pull -t $(TAG) $(ROOT_DIR)

push:
	docker push --platform linux/amd64 $(TAG)

kind-load:
	kind load docker-image $(TAG)

check-exists:
	@echo "Checking if $(TAG) exists"
	docker manifest inspect $(TAG) > /dev/null 2>&1
