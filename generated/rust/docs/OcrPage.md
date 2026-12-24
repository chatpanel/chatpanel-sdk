# OcrPage

## Properties

Name | Type | Description | Notes
------------ | ------------- | ------------- | -------------
**page** | **i32** |  | 
**text** | **String** | Markdown, each table where it stood. | 
**tables** | Option<**Vec<std::collections::HashMap<String, serde_json::Value>>**> | The page's tables as data: `rows` and `cols` (how many), `head` (how many rows are the heading) and `cells`, each `{ r, c, rs?, cs?, text }`. | [optional]
**error** | Option<**String**> | Why this page has no text. | [optional]

[[Back to Model list]](../README.md#documentation-for-models) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to README]](../README.md)


