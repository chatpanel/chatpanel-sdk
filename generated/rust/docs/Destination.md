# Destination

## Properties

Name | Type | Description | Notes
------------ | ------------- | ------------- | -------------
**id** | **String** | Its name (\"Example AI\", \"claude\"). | 
**r#type** | **Type** |  (enum: api, agent) | 
**models** | **Vec<String>** |  | 
**base_url** | Option<**String**> | api: the provider's base URL. | [optional]
**protocol** | Option<**Protocol**> | api: the API shape it speaks. (enum: openai, anthropic) | [optional]
**has_key** | Option<**bool**> | api: a key is saved. | [optional]
**agent** | Option<**String**> | agent: the bridge agent that runs it. | [optional]
**service** | Option<**String**> | Set when an engine the Runtime started serves it. | [optional]
**from_endpoint** | Option<**bool**> | Made from a panel endpoint; deleting that endpoint removes it. | [optional]
**endpoint_id** | Option<**String**> |  | [optional]

[[Back to Model list]](../README.md#documentation-for-models) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to README]](../README.md)


