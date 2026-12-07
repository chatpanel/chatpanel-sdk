

# DictationEditResponse


## Properties

| Name | Type | Description | Notes |
|------------ | ------------- | ------------- | -------------|
|**decision** | [**DictationEditDecision**](DictationEditDecision.md) |  |  |
|**confidence** | **BigDecimal** | The model&#39;s probability for the kind; an instruction under 0.9 is already answered as text. |  |
|**ms** | **BigDecimal** |  |  [optional] |
|**model** | **String** |  |  [optional] |
|**state** | **String** | The engine&#39;s state: ready, loading, downloading, error or off. |  |



