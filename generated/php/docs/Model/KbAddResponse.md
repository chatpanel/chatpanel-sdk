# KbAddResponse

## Properties

Name | Type | Description | Notes
------------ | ------------- | ------------- | -------------
**added** | [**\ChatPanelSdk\Model\KbAddResponseAddedInner[]**](KbAddResponseAddedInner.md) |  |
**unchanged** | [**\ChatPanelSdk\Model\KbAddResponseUnchangedInner[]**](KbAddResponseUnchangedInner.md) | With &#x60;files&#x60;: those whose document is already here as it is (gateway 0.203.0+). &#x60;back&#x60;: an earlier version published again. | [optional]
**skipped** | [**\ChatPanelSdk\Model\KbAddResponseSkippedInner[]**](KbAddResponseSkippedInner.md) |  |
**embedded** | **int** | Passages given a vector in this call. | [optional]
**kb** | [**\ChatPanelSdk\Model\KbStatus**](KbStatus.md) |  |
**ms** | **float** |  | [optional]

[[Back to Model list]](../../README.md#models) [[Back to API list]](../../README.md#endpoints) [[Back to README]](../../README.md)
