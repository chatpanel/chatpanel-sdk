# KbExtractResponse

## Properties

Name | Type | Description | Notes
------------ | ------------- | ------------- | -------------
**fields** | [**Vec<models::KbExtractResult>**](KbExtractResult.md) |  | 
**report** | **std::collections::HashMap<String, serde_json::Value>** | Counts only, no content: fields by state, values refused by reason, calls and time. With `filters.asOf`, `undated` names the documents relied on whose first day nobody stated. With `cases`, `casesLeft` names those time ran out on, field by field. `alike` pairs fields defined in the same words that are not declared `sameAs`. | 
**reach** | Option<[**models::KbReach**](KbReach.md)> |  | [optional]
**next** | **Vec<String>** | The fields not reached, for the next call's `only`. | 
**model** | Option<**String**> |  | [optional]

[[Back to Model list]](../README.md#documentation-for-models) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to README]](../README.md)


