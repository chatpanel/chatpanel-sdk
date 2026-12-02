
# ContextChunk

## Properties
| Name | Type | Description | Notes |
| ------------ | ------------- | ------------- | ------------- |
| **id** | **kotlin.String** |  |  |
| **source** | [**ContextChunkSource**](ContextChunkSource.md) |  |  |
| **content** | **kotlin.String** |  |  |
| **score** | [**java.math.BigDecimal**](java.math.BigDecimal.md) | 0–1 within this answer, after fusion. |  |
| **tokens** | **kotlin.Int** |  |  |
| **title** | **kotlin.String** |  |  [optional] |
| **rawScore** | [**java.math.BigDecimal**](java.math.BigDecimal.md) | The provider&#39;s own score (not comparable across providers). |  [optional] |
| **at** | **kotlin.Long** |  |  [optional] |
| **meta** | [**kotlin.collections.Map&lt;kotlin.String, kotlin.Any&gt;**](kotlin.Any.md) | For a passage: kb, kbName, doc, page, label, section, form, cite, lanes. |  [optional] |



