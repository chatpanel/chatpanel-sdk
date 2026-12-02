# ContextChunk

## Properties

Name | Type | Description | Notes
------------ | ------------- | ------------- | -------------
**id** | **string** |  |
**source** | [**\ChatPanelSdk\Model\ContextChunkSource**](ContextChunkSource.md) |  |
**title** | **string** |  | [optional]
**content** | **string** |  |
**raw_score** | **float** | The provider&#39;s own score (not comparable across providers). | [optional]
**score** | **float** | 0–1 within this answer, after fusion. |
**tokens** | **int** |  |
**at** | **int** |  | [optional]
**meta** | **array<string,mixed>** | For a passage: kb, kbName, doc, page, label, section, form, cite, lanes. | [optional]

[[Back to Model list]](../../README.md#models) [[Back to API list]](../../README.md#endpoints) [[Back to README]](../../README.md)
