ROOT_DIR = $(shell dirname $(realpath $(firstword $(MAKEFILE_LIST))))
VERSION = 11.8.3-debian-12-r0
TAG = docker-registry.osc.edu/kubernetes/bitnami/mariadb:$(VERSION)-osc

build:
	docker build -t $(TAG) $(ROOT_DIR)

push:
	docker push $(TAG)

kind-load:
	kind load docker-image $(TAG)

check-exists:
	@echo "Checking if $(TAG) exists"
	docker manifest inspect $(TAG) > /dev/null 2>&1
