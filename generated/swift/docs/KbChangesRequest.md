# KbChangesRequest

## Properties
Name | Type | Description | Notes
------------ | ------------- | ------------- | -------------
**since** | [**KbChangesRequestSince**](KbChangesRequestSince.md) |  | [optional] 
**docs** | **[String]** | Only these documents, whenever they were added. | [optional] 
**limit** | **Int** | Statements listed per document and kind; &#x60;more&#x60; counts the rest. | [optional] [default to 50]
**schema** | **[String: JSONValue]** | The schema as it is now. | [optional] 
**fields** | [KbExtractField] |  | [optional] 
**before** | [**KbRun**](KbRun.md) |  | [optional] 
**answers** | [KbExtractResult] | A new run, to compare with &#x60;before.answers&#x60;. | [optional] 

[[Back to Model list]](../README.md#documentation-for-models) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to README]](../README.md)


