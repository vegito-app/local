export VEGITO_DOCKER_PUBLIC_IMAGES_VERSION ?= v0.0.51

# Google Cloud Registry (GCR) configuration
GOOGLE_CLOUD_DOCKER_REGISTRY ?= $(GOOGLE_CLOUD_REGION)-docker.pkg.dev
GOOGLE_CLOUD_PROJECT_DOCKER_REGISTRY ?= $(GOOGLE_CLOUD_DOCKER_REGISTRY)/$(GOOGLE_CLOUD_PROJECT_ID)

DOCKER ?= docker

vegito-docker-gcr-login: gcloud-auth-docker
	@echo "Logging into $(GOOGLE_CLOUD_PROJECT_DOCKER_REGISTRY)"
	@$(DOCKER) login $(GOOGLE_CLOUD_PROJECT_DOCKER_REGISTRY)
.PHONY: vegito-docker-gcr-login

-include $(LOCAL_DIR)/docker-io.mk
-include $(LOCAL_DIR)/docker-buildx.mk

# Docker Buildx configuration

export VEGITO_DOCKER_REGISTRIES ?= lab

# Registry authentication

vegito-docker-login:
	@docker-registry-login
.PHONY: vegito-docker-login

vegito-docker-images-multi-registry-release: $(VEGITO_DOCKER_REGISTRIES:%=vegito-docker-%-images-release)
	@echo "✅ DevBuilt local images tagged for all registries successfully. No push performed."
.PHONY: vegito-docker-images-multi-registry-release

vegito-docker-gcr-images-release: vegito-docker-images-release
.PHONY: vegito-docker-gcr-images-release

# Allow a CI environment variable to override this value if a shorten build is more suitable.
LOCAL_IMAGES_CI_RELEASE_TARGETS ?= vegito-docker-buildx-images-multi-registry-release-ciÒ

# Build all images (CI)
# In this variant, images are built and pushed to the remote registry.
vegito-docker-images-ci: $(LOCAL_IMAGES_CI_RELEASE_TARGETS)
.PHONY: vegito-docker-images-ci


vegito-docker-clean: 
	@echo "🧹 Cleaning up Docker..."
	@$(DOCKER) system prune --all --force
.PHONY: vegito-docker-clean

vegito-docker-clean-all:
	@$(MAKE) -j \
	  vegito-docker-clean \
	  vegito-docker-buildx-clean \
	  vegito-docker-buildx-cache-clean
.PHONY: vegito-docker-clean-all

vegito-docker-tags-md-ci: local-release-docker-buildx-tags-list-ci-md
.PHONY: vegito-docker-tags-md-ci
