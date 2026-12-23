# ChatPanel.Sdk.Model.WebSearchResponseFanout
Present when several engines were asked at once (since gateway 0.233.0): why (`fresh` · `slow` · `weak` · `always`) and which. Gateways 0.236.0 and later may also have sent `learning`; it is no longer sent.

## Properties

Name | Type | Description | Notes
------------ | ------------- | ------------- | -------------
**Why** | **string** |  | [optional] 
**Engines** | **List&lt;string&gt;** |  | [optional] 

[[Back to Model list]](../../README.md#documentation-for-models) [[Back to API list]](../../README.md#documentation-for-api-endpoints) [[Back to README]](../../README.md)

