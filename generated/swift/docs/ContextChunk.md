# ContextChunk

## Properties
Name | Type | Description | Notes
------------ | ------------- | ------------- | -------------
**id** | **String** |  | 
**source** | [**ContextChunkSource**](ContextChunkSource.md) |  | 
**title** | **String** |  | [optional] 
**content** | **String** |  | 
**rawScore** | **Double** | The provider&#39;s own score (not comparable across providers). | [optional] 
**score** | **Double** | 0–1 within this answer, after fusion. | 
**tokens** | **Int** |  | 
**at** | **Int64** |  | [optional] 
**meta** | **[String: JSONValue]** | For a passage: kb, kbName, doc, page, label, section, form, cite, lanes. | [optional] 

[[Back to Model list]](../README.md#documentation-for-models) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to README]](../README.md)


