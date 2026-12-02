# ContextChunk

## Properties

Name | Type | Description | Notes
------------ | ------------- | ------------- | -------------
**id** | **String** |  | 
**source** | [**models::ContextChunkSource**](ContextChunkSource.md) |  | 
**title** | Option<**String**> |  | [optional]
**content** | **String** |  | 
**raw_score** | Option<**f64**> | The provider's own score (not comparable across providers). | [optional]
**score** | **f64** | 0–1 within this answer, after fusion. | 
**tokens** | **i32** |  | 
**at** | Option<**i64**> |  | [optional]
**meta** | Option<**std::collections::HashMap<String, serde_json::Value>**> | For a passage: kb, kbName, doc, page, label, section, form, cite, lanes. | [optional]

[[Back to Model list]](../README.md#documentation-for-models) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to README]](../README.md)


