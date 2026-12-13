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

export VEGITO_DOCKER_REGISTRIES ?= lab

vegito-docker-images-multi-registry-release-ci: vegito-docker-buildx-images-multi-registry-release-ci
	@echo "✅ CI Built and pushed images to all registries successfully."
.PHONY: vegito-docker-images-multi-registry-release-ci

vegito-docker-images-gcr-release-ci: vegito-docker-buildx-images-release-ci
.PHONY: vegito-docker-gcr-images-ci

vegito-docker-login:
	@docker-registry-login
.PHONY: vegito-docker-login

vegito-docker-gcr-images-release: vegito-docker-images-release
.PHONY: vegito-docker-gcr-images-release

# Allow a CI environment variable to override this value if a shorten build is more suitable.
LOCAL_IMAGES_CI_RELEASE_TARGETS ?= vegito-docker-images-multi-registry-release-ci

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

