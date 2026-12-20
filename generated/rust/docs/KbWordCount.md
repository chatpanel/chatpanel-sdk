# KbWordCount

## Properties

Name | Type | Description | Notes
------------ | ------------- | ------------- | -------------
**word** | **String** |  | 
**places** | **i32** | How often it stands in the passages. | 
**pages** | **i32** | On how many pages. | 
**r#true** | Option<**Vec<i32>**> | The first of those pages. | [optional]
**forms** | [**Vec<models::KbWordCountFormsInner>**](KbWordCountFormsInner.md) | The word with what is joined to it (`LR3`, `LR3-40 (M)`), the most frequent first. | 
**more** | Option<**i32**> | Forms not listed. | [optional]

[[Back to Model list]](../README.md#documentation-for-models) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to README]](../README.md)


