# KbGraphResponse

## Properties
Name | Type | Description | Notes
------------ | ------------- | ------------- | -------------
**node** | [**KbGraphResponseNode**](KbGraphResponseNode.md) |  | 
**neighbours** | [KbGraphResponseNeighboursInner] |  | 
**to** | **String** |  | [optional] 
**path** | [KbGraphResponsePathInner] |  | [optional] 
**passages** | [KbGraphResponsePassagesInner] | Since 0.149.0 — the passages one step reaches, each with why: &#x60;defines it&#x60;, &#x60;uses it&#x60;, &#x60;mentions it&#x60;, &#x60;the section on it&#x60;, &#x60;in this section&#x60;, &#x60;refers to it&#x60;, &#x60;it refers to &lt;Table 3&gt;&#x60;, &#x60;this passage&#x60;. | [optional] 
**next** | [KbGraphResponseNextInner] | Since 0.149.0 — the names to step to next, toward the question when one was sent. | [optional] 
**message** | **String** |  | [optional] 

[[Back to Model list]](../README.md#documentation-for-models) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to README]](../README.md)


