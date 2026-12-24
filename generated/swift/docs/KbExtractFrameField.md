# KbExtractFrameField

## Properties
Name | Type | Description | Notes
------------ | ------------- | ------------- | -------------
**id** | **String** |  | 
**title** | **String** |  | 
**state** | **String** | &#x60;rule&#x60;: no number is stated, and &#x60;rules&#x60; says how it is set (gateway 0.261.0+). | 
**values** | [KbExtractValue] |  | 
**rules** | [KbExtractValue] | For a number: what the documents state in words in its place, each quoted and cited; &#x60;value&#x60; is those words. | [optional] 
**rejected** | [KbExtractValue] |  | 
**passages** | [KbExtractCite] |  | 
**error** | **String** |  | [optional] 
**sameAs** | **String** | Answered by this field&#39;s lookup. | [optional] 
**needs** | [KbNeed] |  | [optional] 
**cases** | [KbExtractResultCasesInner] | With &#x60;cases&#x60; asked: each by its state. &#x60;general&#x60;: no value of its own, and one that is limited to no case. | [optional] 
**more** | **Bool** | Its passages or its time ran out while they were still giving values: there may be more than these. | [optional] 
**trace** | [**KbExtractResultTrace**](KbExtractResultTrace.md) |  | 

[[Back to Model list]](../README.md#documentation-for-models) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to README]](../README.md)


