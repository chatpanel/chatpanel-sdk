

# SearchStatusEnginesInner


## Properties

| Name | Type | Description | Notes |
|------------ | ------------- | ------------- | -------------|
|**id** | **String** | &#x60;searxng&#x60;, a results page (&#x60;bing&#x60;, &#x60;duckduckgo&#x60;…) or &#x60;api:&lt;id&gt;&#x60;. |  |
|**name** | **String** |  |  |
|**kind** | **String** |  |  |
|**enabled** | **Boolean** |  |  |
|**pinned** | **Boolean** | The person put it here; otherwise its place is Auto (its score). |  |
|**score** | **BigDecimal** |  |  [optional] |
|**success** | **BigDecimal** |  |  [optional] |
|**searches** | **Integer** |  |  [optional] |
|**ms** | **BigDecimal** |  |  [optional] |
|**lastFailure** | **String** |  |  [optional] |
|**lastFailureAt** | **Long** |  |  [optional] |
|**windows** | [**Map&lt;String, SearchStatusEnginesInnerWindowsValue&gt;**](SearchStatusEnginesInnerWindowsValue.md) |  |  [optional] |
|**allowance** | [**SearchStatusEnginesInnerAllowance**](SearchStatusEnginesInnerAllowance.md) |  |  [optional] |
|**restingUntil** | **Long** |  |  [optional] |
|**reason** | **String** |  |  [optional] |



