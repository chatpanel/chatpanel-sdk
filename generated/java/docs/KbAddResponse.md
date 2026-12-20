

# KbAddResponse


## Properties

| Name | Type | Description | Notes |
|------------ | ------------- | ------------- | -------------|
|**added** | [**List&lt;KbAddResponseAddedInner&gt;**](KbAddResponseAddedInner.md) |  |  |
|**unchanged** | [**List&lt;KbAddResponseUnchangedInner&gt;**](KbAddResponseUnchangedInner.md) | With &#x60;files&#x60;: those whose document is already here as it is (gateway 0.203.0+). &#x60;back&#x60;: an earlier version published again. |  [optional] |
|**skipped** | [**List&lt;KbAddResponseSkippedInner&gt;**](KbAddResponseSkippedInner.md) |  |  |
|**embedded** | **Integer** | Passages given a vector in this call. |  [optional] |
|**kb** | [**KbStatus**](KbStatus.md) |  |  |
|**ms** | **BigDecimal** |  |  [optional] |



