ROOT_DIR = $(shell dirname $(realpath $(firstword $(MAKEFILE_LIST))))
VERSION = 17.6.0-debian-12-r4
TAG = docker-registry.osc.edu/kubernetes/bitnami/postgresql:$(VERSION)-osc

build:
	docker build --build-arg VERSION=$(VERSION) -t $(TAG) $(ROOT_DIR)

push:
	docker push $(TAG)

kind-load:
	kind load docker-image $(TAG)

check-exists:
	@echo "Checking if $(TAG) exists"
	docker manifest inspect $(TAG) > /dev/null 2>&1
