# ChatPanel.Sdk.Model.DestinationInput

## Properties

Name | Type | Description | Notes
------------ | ------------- | ------------- | -------------
**Id** | **string** | Letters, numbers, spaces and . _ : @ + ( ) - ; no slashes. | 
**Type** | **string** |  | [optional] [default to TypeEnum.Api]
**Models** | [**DestinationInputModels**](DestinationInputModels.md) |  | [optional] 
**BaseUrl** | **string** | api: required, http(s). | [optional] 
**Protocol** | **string** |  | [optional] [default to ProtocolEnum.Openai]
**ApiKey** | **string** | api: write-only. Leave out to keep the saved one (same address only). | [optional] 
**Agent** | **string** |  | [optional] 

[[Back to Model list]](../../README.md#documentation-for-models) [[Back to API list]](../../README.md#documentation-for-api-endpoints) [[Back to README]](../../README.md)

