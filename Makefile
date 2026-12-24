SHELL := /bin/sh
.DEFAULT_GOAL := help

TERRAFORM ?= terraform
TF_DIRS := bootstrap/terraform-state environments/dev $(sort $(wildcard modules/*)) $(sort $(wildcard examples/*))

.PHONY: help fmt fmt-check validate

help:
	@printf '%s\n' \
	  'make fmt        Format all Terraform files.' \
	  'make fmt-check  Check Terraform formatting without changing files.' \
	  'make validate   Initialize with backends disabled and validate every Terraform root/module.'

fmt:
	$(TERRAFORM) fmt -recursive

fmt-check:
	$(TERRAFORM) fmt -check -recursive

validate:
	@set -eu; \
	for directory in $(TF_DIRS); do \
	  printf '\nValidating %s\n' "$$directory"; \
	  $(TERRAFORM) -chdir="$$directory" init -backend=false -input=false -no-color; \
	  $(TERRAFORM) -chdir="$$directory" validate -no-color; \
	done
