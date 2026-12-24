# KbExtractResult

## Properties

Name | Type | Description | Notes
------------ | ------------- | ------------- | -------------
**id** | **String** |  | 
**title** | **String** |  | 
**state** | **State** | `rule`: no number is stated, and `rules` says how it is set (gateway 0.261.0+). (enum: found, conflict, rule, not_stated, no_evidence, not_reached, error, evidence, weak) | 
**values** | [**Vec<models::KbExtractValue>**](KbExtractValue.md) |  | 
**rules** | Option<[**Vec<models::KbExtractValue>**](KbExtractValue.md)> | For a number: what the documents state in words in its place, each quoted and cited; `value` is those words. | [optional]
**rejected** | [**Vec<models::KbExtractValue>**](KbExtractValue.md) |  | 
**passages** | [**Vec<models::KbExtractCite>**](KbExtractCite.md) |  | 
**error** | Option<**String**> |  | [optional]
**same_as** | Option<**String**> | Answered by this field's lookup. | [optional]
**needs** | Option<[**Vec<models::KbNeed>**](KbNeed.md)> |  | [optional]
**cases** | Option<[**Vec<models::KbExtractResultCasesInner>**](KbExtractResultCasesInner.md)> | With `cases` asked: each by its state. `general`: no value of its own, and one that is limited to no case. | [optional]
**more** | Option<**bool**> | Its passages or its time ran out while they were still giving values: there may be more than these. | [optional]
**trace** | [**models::KbExtractResultTrace**](KbExtractResultTrace.md) |  | 

[[Back to Model list]](../README.md#documentation-for-models) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to README]](../README.md)


