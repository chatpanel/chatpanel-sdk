# ChatPanel.Sdk.Model.KbGraphResponse

## Properties

Name | Type | Description | Notes
------------ | ------------- | ------------- | -------------
**Node** | [**KbGraphResponseNode**](KbGraphResponseNode.md) |  | 
**Neighbours** | [**List&lt;KbGraphResponseNeighboursInner&gt;**](KbGraphResponseNeighboursInner.md) |  | 
**To** | **string** |  | [optional] 
**Path** | [**List&lt;KbGraphResponsePathInner&gt;**](KbGraphResponsePathInner.md) |  | [optional] 
**Passages** | [**List&lt;KbGraphResponsePassagesInner&gt;**](KbGraphResponsePassagesInner.md) | Since 0.149.0 — the passages one step reaches, each with why: &#x60;defines it&#x60;, &#x60;uses it&#x60;, &#x60;mentions it&#x60;, &#x60;the section on it&#x60;, &#x60;in this section&#x60;, &#x60;refers to it&#x60;, &#x60;it refers to &lt;Table 3&gt;&#x60;, &#x60;this passage&#x60;. | [optional] 
**Next** | [**List&lt;KbGraphResponseNextInner&gt;**](KbGraphResponseNextInner.md) | Since 0.149.0 — the names to step to next, toward the question when one was sent. | [optional] 
**Message** | **string** |  | [optional] 

[[Back to Model list]](../../README.md#documentation-for-models) [[Back to API list]](../../README.md#documentation-for-api-endpoints) [[Back to README]](../../README.md)

