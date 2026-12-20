# ChatPanel.Sdk.Model.KbChangesRequest

## Properties

Name | Type | Description | Notes
------------ | ------------- | ------------- | -------------
**Since** | [**KbChangesRequestSince**](KbChangesRequestSince.md) |  | [optional] 
**Docs** | **List&lt;string&gt;** | Only these documents, whenever they were added. | [optional] 
**Limit** | **int** | Statements listed per document and kind; &#x60;more&#x60; counts the rest. | [optional] [default to 50]
**Schema** | **Dictionary&lt;string, Object&gt;** | The schema as it is now. | [optional] 
**Fields** | [**List&lt;KbExtractField&gt;**](KbExtractField.md) |  | [optional] 
**Before** | [**KbRun**](KbRun.md) |  | [optional] 
**Answers** | [**List&lt;KbExtractResult&gt;**](KbExtractResult.md) | A new run, to compare with &#x60;before.answers&#x60;. | [optional] 

[[Back to Model list]](../../README.md#documentation-for-models) [[Back to API list]](../../README.md#documentation-for-api-endpoints) [[Back to README]](../../README.md)

