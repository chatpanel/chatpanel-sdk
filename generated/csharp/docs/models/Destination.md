# ChatPanel.Sdk.Model.Destination
Where the gateway can send a turn — an API provider or a local CLI agent. The key is never returned.

## Properties

Name | Type | Description | Notes
------------ | ------------- | ------------- | -------------
**Id** | **string** | Its name (\&quot;Example AI\&quot;, \&quot;claude\&quot;). | 
**Type** | **string** |  | 
**Models** | **List&lt;string&gt;** |  | 
**BaseUrl** | **string** | api: the provider&#39;s base URL. | [optional] 
**Protocol** | **string** | api: the API shape it speaks. | [optional] 
**HasKey** | **bool** | api: a key is saved. | [optional] 
**Agent** | **string** | agent: the bridge agent that runs it. | [optional] 
**Service** | **string** | Set when an engine the Runtime started serves it. | [optional] 
**FromEndpoint** | **bool** | Made from a panel endpoint; deleting that endpoint removes it. | [optional] 
**EndpointId** | **string** |  | [optional] 

[[Back to Model list]](../../README.md#documentation-for-models) [[Back to API list]](../../README.md#documentation-for-api-endpoints) [[Back to README]](../../README.md)

