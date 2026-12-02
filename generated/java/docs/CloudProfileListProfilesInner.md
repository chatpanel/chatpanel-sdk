

# CloudProfileListProfilesInner


## Properties

| Name | Type | Description | Notes |
|------------ | ------------- | ------------- | -------------|
|**from** | [**FromEnum**](#FromEnum) | aws: the shared credentials file (any S3-compatible store, Bedrock) · oci: an OCI config profile (OCI Object Storage, its own API). |  |
|**name** | **String** |  |  |
|**region** | **String** |  |  [optional] |
|**endpoint** | **String** | The profile&#39;s endpoint_url |  [optional] |
|**usable** | **Boolean** |  |  |
|**why** | **String** | Why a profile cannot sign here. |  [optional] |



## Enum: FromEnum

| Name | Value |
|---- | -----|
| AWS | &quot;aws&quot; |
| OCI | &quot;oci&quot; |



