

# ContextResponse


## Properties

| Name | Type | Description | Notes |
|------------ | ------------- | ------------- | -------------|
|**query** | **String** |  |  [optional] |
|**chunks** | [**List&lt;ContextChunk&gt;**](ContextChunk.md) |  |  |
|**tokens** | **Integer** |  |  |
|**dropped** | **List&lt;String&gt;** | Ranked passages that did not fit max_tokens. |  [optional] |
|**providers** | [**Map&lt;String, ContextResponseProvidersValue&gt;**](ContextResponseProvidersValue.md) |  |  |
|**reranked** | **Boolean** |  |  [optional] |
|**ms** | **BigDecimal** |  |  [optional] |



