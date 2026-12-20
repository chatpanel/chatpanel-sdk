# ChatPanel.Sdk.Model.KbExtractResultTrace
What was searched, read and spent; `lost` says where a field with no value was lost (search, read, gate).

## Properties

Name | Type | Description | Notes
------------ | ------------- | ------------- | -------------
**Queries** | **List&lt;string&gt;** |  | [optional] 
**Read** | **List&lt;string&gt;** |  | [optional] 
**Rounds** | **int** |  | [optional] 
**Seeks** | **List&lt;Dictionary&lt;string, Object&gt;&gt;** | Each time it was looked for elsewhere: &#x60;{ searches, around, fresh }&#x60; — leads asked for, and passages not read before that they brought. | [optional] 
**Follows** | **List&lt;Dictionary&lt;string, Object&gt;&gt;** | Each place it was sent to: &#x60;{ ref, from, state, passages }&#x60; - &#x60;opened&#x60;, &#x60;read&#x60; already, &#x60;empty&#x60;, &#x60;missing&#x60;. | [optional] 
**Calls** | **int** |  | [optional] 
**SearchMs** | **decimal** |  | [optional] 
**ModelMs** | **decimal** |  | [optional] 
**Lost** | **string** |  | [optional] 

[[Back to Model list]](../../README.md#documentation-for-models) [[Back to API list]](../../README.md#documentation-for-api-endpoints) [[Back to README]](../../README.md)

