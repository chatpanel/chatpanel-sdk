# ChatPanel.Sdk.Model.ContextChunk

## Properties

Name | Type | Description | Notes
------------ | ------------- | ------------- | -------------
**Id** | **string** |  | 
**Source** | [**ContextChunkSource**](ContextChunkSource.md) |  | 
**Content** | **string** |  | 
**Score** | **decimal** | 0–1 within this answer, after fusion. | 
**Tokens** | **int** |  | 
**Title** | **string** |  | [optional] 
**RawScore** | **decimal** | The provider&#39;s own score (not comparable across providers). | [optional] 
**At** | **long** |  | [optional] 
**Meta** | **Dictionary&lt;string, Object&gt;** | For a passage: kb, kbName, doc, page, label, section, form, cite, lanes. | [optional] 

[[Back to Model list]](../../README.md#documentation-for-models) [[Back to API list]](../../README.md#documentation-for-api-endpoints) [[Back to README]](../../README.md)

