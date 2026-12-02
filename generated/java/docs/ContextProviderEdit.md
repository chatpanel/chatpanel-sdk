

# ContextProviderEdit

One configured provider. bedrock: region, knowledgeBaseId, accessKeyId, secretAccessKey, sessionToken? · gateway: url (https), token, trusted? · bucket: provider (oci|r2|aws|minio|b2|custom), endpoint?, namespace? (OCI), accountId? (R2), region, bucket, prefix, addressing (path|virtual), role (replica|builder), kbId, pollMinutes, credentials { accessKeyId, secretAccessKey } or { profile, from: aws|oci } (a profile on the gateway's computer — GET /v1/context/profiles; an OCI config profile signs OCI's own API and finds the namespace itself). A Bedrock source may also name credentials { profile }.

## Properties

| Name | Type | Description | Notes |
|------------ | ------------- | ------------- | -------------|
|**id** | **String** |  |  |
|**kind** | [**KindEnum**](#KindEnum) |  |  [optional] |
|**name** | **String** |  |  [optional] |
|**enabled** | **Boolean** |  |  [optional] |
|**remove** | **Boolean** |  |  [optional] |



## Enum: KindEnum

| Name | Value |
|---- | -----|
| BEDROCK | &quot;bedrock&quot; |
| GATEWAY | &quot;gateway&quot; |
| BUCKET | &quot;bucket&quot; |



