# KbChangesRequest

## Properties

Name | Type | Description | Notes
------------ | ------------- | ------------- | -------------
**since** | Option<[**models::KbChangesRequestSince**](KbChangesRequestSince.md)> |  | [optional]
**docs** | Option<**Vec<String>**> | Only these documents, whenever they were added. | [optional]
**limit** | Option<**i32**> | Statements listed per document and kind; `more` counts the rest. | [optional][default to 50]
**schema** | Option<**std::collections::HashMap<String, serde_json::Value>**> | The schema as it is now. | [optional]
**fields** | Option<[**Vec<models::KbExtractField>**](KbExtractField.md)> |  | [optional]
**before** | Option<[**models::KbRun**](KbRun.md)> |  | [optional]
**answers** | Option<[**Vec<models::KbExtractResult>**](KbExtractResult.md)> | A new run, to compare with `before.answers`. | [optional]

[[Back to Model list]](../README.md#documentation-for-models) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to README]](../README.md)


