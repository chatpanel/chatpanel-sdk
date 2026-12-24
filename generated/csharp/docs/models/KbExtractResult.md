# ChatPanel.Sdk.Model.KbExtractResult

## Properties

Name | Type | Description | Notes
------------ | ------------- | ------------- | -------------
**Id** | **string** |  | 
**Title** | **string** |  | 
**State** | **string** | &#x60;rule&#x60;: no number is stated, and &#x60;rules&#x60; says how it is set (gateway 0.261.0+). | 
**Values** | [**List&lt;KbExtractValue&gt;**](KbExtractValue.md) |  | 
**Rejected** | [**List&lt;KbExtractValue&gt;**](KbExtractValue.md) |  | 
**Passages** | [**List&lt;KbExtractCite&gt;**](KbExtractCite.md) |  | 
**Trace** | [**KbExtractResultTrace**](KbExtractResultTrace.md) |  | 
**Rules** | [**List&lt;KbExtractValue&gt;**](KbExtractValue.md) | For a number: what the documents state in words in its place, each quoted and cited; &#x60;value&#x60; is those words. | [optional] 
**Error** | **string** |  | [optional] 
**SameAs** | **string** | Answered by this field&#39;s lookup. | [optional] 
**Needs** | [**List&lt;KbNeed&gt;**](KbNeed.md) |  | [optional] 
**Cases** | [**List&lt;KbExtractResultCasesInner&gt;**](KbExtractResultCasesInner.md) | With &#x60;cases&#x60; asked: each by its state. &#x60;general&#x60;: no value of its own, and one that is limited to no case. | [optional] 
**More** | **bool** | Its passages or its time ran out while they were still giving values: there may be more than these. | [optional] 

[[Back to Model list]](../../README.md#documentation-for-models) [[Back to API list]](../../README.md#documentation-for-api-endpoints) [[Back to README]](../../README.md)

