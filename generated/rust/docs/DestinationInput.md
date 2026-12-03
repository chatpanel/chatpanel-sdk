# DestinationInput

## Properties

Name | Type | Description | Notes
------------ | ------------- | ------------- | -------------
**id** | **String** | Letters, numbers, spaces and . _ : @ + ( ) - ; no slashes. | 
**r#type** | Option<**Type**> |  (enum: api, agent) | [optional][default to Api]
**models** | Option<[**models::DestinationInputModels**](DestinationInputModels.md)> |  | [optional]
**base_url** | Option<**String**> | api: required, http(s). | [optional]
**protocol** | Option<**Protocol**> |  (enum: openai, anthropic) | [optional][default to Openai]
**api_key** | Option<**String**> | api: write-only. Leave out to keep the saved one (same address only). | [optional]
**agent** | Option<**String**> |  | [optional]

[[Back to Model list]](../README.md#documentation-for-models) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to README]](../README.md)


