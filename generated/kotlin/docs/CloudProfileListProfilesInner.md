
# CloudProfileListProfilesInner

## Properties
| Name | Type | Description | Notes |
| ------------ | ------------- | ------------- | ------------- |
| **from** | [**inline**](#From) | aws: the shared credentials file (any S3-compatible store, Bedrock) · oci: an OCI config profile (OCI Object Storage, its own API). |  |
| **name** | **kotlin.String** |  |  |
| **usable** | **kotlin.Boolean** |  |  |
| **region** | **kotlin.String** |  |  [optional] |
| **endpoint** | **kotlin.String** | The profile&#39;s endpoint_url |  [optional] |
| **why** | **kotlin.String** | Why a profile cannot sign here. |  [optional] |


<a id="From"></a>
## Enum: from
| Name | Value |
| ---- | ----- |
| from | aws, oci |



