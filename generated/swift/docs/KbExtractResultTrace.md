# KbExtractResultTrace

## Properties
Name | Type | Description | Notes
------------ | ------------- | ------------- | -------------
**queries** | **[String]** |  | [optional] 
**read** | **[String]** |  | [optional] 
**rounds** | **Int** |  | [optional] 
**seeks** | [[String: JSONValue]] | Each time it was looked for elsewhere: &#x60;{ searches, around, fresh }&#x60; — leads asked for, and passages not read before that they brought. | [optional] 
**follows** | [[String: JSONValue]] | Each place it was sent to: &#x60;{ ref, from, state, passages }&#x60; - &#x60;opened&#x60;, &#x60;read&#x60; already, &#x60;empty&#x60;, &#x60;missing&#x60;. | [optional] 
**calls** | **Int** |  | [optional] 
**searchMs** | **Double** |  | [optional] 
**modelMs** | **Double** |  | [optional] 
**lost** | **String** |  | [optional] 

[[Back to Model list]](../README.md#documentation-for-models) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to README]](../README.md)


