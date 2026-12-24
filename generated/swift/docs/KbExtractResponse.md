# KbExtractResponse

## Properties
Name | Type | Description | Notes
------------ | ------------- | ------------- | -------------
**fields** | [KbExtractResult] |  | 
**report** | **[String: JSONValue]** | Counts only, no content: fields by state, values refused by reason, calls and time. With &#x60;filters.asOf&#x60;, &#x60;undated&#x60; names the documents relied on whose first day nobody stated. With &#x60;cases&#x60;, &#x60;casesLeft&#x60; names those time ran out on, field by field. &#x60;alike&#x60; pairs fields defined in the same words that are not declared &#x60;sameAs&#x60;. | 
**reach** | [**KbReach**](KbReach.md) |  | [optional] 
**next** | **[String]** | The fields not reached, for the next call&#39;s &#x60;only&#x60;. | 
**model** | **String** |  | [optional] 

[[Back to Model list]](../README.md#documentation-for-models) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to README]](../README.md)


