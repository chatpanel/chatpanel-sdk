# ChatPanel.Sdk.Model.ContextProviderEdit
One configured provider. bedrock: region, knowledgeBaseId, accessKeyId, secretAccessKey, sessionToken? · gateway: url (https), token, trusted? · bucket: provider (oci|r2|aws|minio|b2|custom), endpoint?, namespace? (OCI), accountId? (R2), region, bucket, prefix, addressing (path|virtual), role (replica|builder), kbId, pollMinutes, credentials { accessKeyId, secretAccessKey } or { profile, from: aws|oci } (a profile on the gateway's computer — GET /v1/context/profiles; an OCI config profile signs OCI's own API and finds the namespace itself). A Bedrock source may also name credentials { profile }.

## Properties

Name | Type | Description | Notes
------------ | ------------- | ------------- | -------------
**Id** | **string** |  | 
**Kind** | **string** |  | [optional] 
**Name** | **string** |  | [optional] 
**Enabled** | **bool** |  | [optional] 
**Remove** | **bool** |  | [optional] 

[[Back to Model list]](../../README.md#documentation-for-models) [[Back to API list]](../../README.md#documentation-for-api-endpoints) [[Back to README]](../../README.md)

