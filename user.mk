gcloud-user-compute-instance-suspend:
	@echo "⏸️  Suspending compute instance dev-$(VEGITO_PROJECT_USER)..."
	@$(GCLOUD) compute instances suspend dev-$(VEGITO_PROJECT_USER) --zone=$(GOOGLE_CLOUD_REGION)-b
.PHONY: gcloud-user-suspend

gcloud-user-compute-instance-start:
	@echo "▶️  Starting compute instance dev-$(VEGITO_PROJECT_USER)..."
	@$(GCLOUD) compute instances start dev-$(VEGITO_PROJECT_USER) --zone=$(GOOGLE_CLOUD_REGION)-b
.PHONY: gcloud-user-start

gcloud-user-compute-instance-status:
	@echo "ℹ️  Status of compute instance dev-$(VEGITO_PROJECT_USER)..."
	@$(GCLOUD) compute instances describe dev-$(VEGITO_PROJECT_USER) --zone=$(GOOGLE_CLOUD_REGION)-b --format='get(status)'
.PHONY: gcloud-user-status