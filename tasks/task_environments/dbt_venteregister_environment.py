import flyte

from task_environments.service_accounts import ServiceAccounts
from task_environments.secrets import Secret
from task_environments.default_image import default_image


environment_name = "dbt_venteregister_environment"
service_account = ServiceAccounts.DBT_SA

image_name = "dbt_docs_venteregister_image"
requirements_path = "requirements/requirements_dbt.txt"
dbt_folder_path = "../dbt_venteregister"

# Build image
image = default_image(image_name=image_name,
                      requirements_path=requirements_path,
                      source_folder_path=dbt_folder_path)



# Secrets
secrets: list[flyte.Secret] = [secret.flyte_secret for secret in Secret]

# Task Environment
dbt_venteregister_environment = flyte.TaskEnvironment(
    name=environment_name,
    service_account=service_account,
    secrets=secrets, image=image
)
