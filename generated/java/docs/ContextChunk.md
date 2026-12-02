

# ContextChunk


## Properties

| Name | Type | Description | Notes |
|------------ | ------------- | ------------- | -------------|
|**id** | **String** |  |  |
|**source** | [**ContextChunkSource**](ContextChunkSource.md) |  |  |
|**title** | **String** |  |  [optional] |
|**content** | **String** |  |  |
|**rawScore** | **BigDecimal** | The provider&#39;s own score (not comparable across providers). |  [optional] |
|**score** | **BigDecimal** | 0–1 within this answer, after fusion. |  |
|**tokens** | **Integer** |  |  |
|**at** | **Long** |  |  [optional] |
|**meta** | **Map&lt;String, Object&gt;** | For a passage: kb, kbName, doc, page, label, section, form, cite, lanes. |  [optional] |



