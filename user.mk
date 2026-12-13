ROOT_ADMIN_SERVICE_ACCOUNT ?= root-admin@$(PROD_GOOGLE_CLOUD_PROJECT_ID).iam.gserviceaccount.com
VEGITO_GCLOUD_DEVELOPER_SERVICE_ACCOUNT	?= $(VEGITO_PROJECT_USER)-$(INFRA_ENV)@$(GOOGLE_CLOUD_PROJECT_ID).iam.gserviceaccount.com

GCLOUD_SERVICE_ACCOUNTS ?= $(sort \
    $(VEGITO_GCLOUD_DEVELOPER_SERVICE_ACCOUNT) \
    $(ROOT_ADMIN_SERVICE_ACCOUNT))

gcloud-user-sa-permission-list:
	@$(GCLOUD) projects get-iam-policy "$(GOOGLE_CLOUD_PROJECT_ID)" \
	  --format=json \
	  | jq --arg ACCOUNT "$(VEGITO_GCLOUD_DEVELOPER_SERVICE_ACCOUNT)" ' \
	  	.bindings[] \
	  	| select(.members[]? == $(VEGITO_GCLOUD_DEVELOPER_SERVICE_ACCOUNT)) \
	  	| .role' \
	  | xargs -I{} gcloud iam roles describe {} \
	  	--project="$(GOOGLE_CLOUD_PROJECT_ID)" \
	  	--format="value(includedPermissions)" \
  	  | wc -l
.PHONY: gcloud-user-sa-permission-list

gcloud-user-compute-instance-suspend:
	@echo "⏸️  Suspending compute instance $(INFRA_ENV)-$(VEGITO_PROJECT_USER)..."
	@$(GCLOUD) compute instances suspend $(INFRA_ENV)-$(VEGITO_PROJECT_USER) --zone=$(GOOGLE_CLOUD_REGION)-b
.PHONY: gcloud-user-suspend

gcloud-user-compute-instance-start:
	@echo "▶️  Starting compute instance $(INFRA_ENV)-$(VEGITO_PROJECT_USER)..."
	@$(GCLOUD) compute instances start $(INFRA_ENV)-$(VEGITO_PROJECT_USER) --zone=$(GOOGLE_CLOUD_REGION)-b
.PHONY: gcloud-user-start

gcloud-user-compute-instance-status:
	@echo "ℹ️  Status of compute instance $(INFRA_ENV)-$(VEGITO_PROJECT_USER)..."
	@$(GCLOUD) compute instances describe $(INFRA_ENV)-$(VEGITO_PROJECT_USER) --zone=$(GOOGLE_CLOUD_REGION)-b --format='get(status)'
.PHONY: gcloud-user-status