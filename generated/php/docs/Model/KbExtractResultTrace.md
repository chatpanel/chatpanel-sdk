# KbExtractResultTrace

## Properties

Name | Type | Description | Notes
------------ | ------------- | ------------- | -------------
**queries** | **string[]** |  | [optional]
**read** | **string[]** |  | [optional]
**rounds** | **int** |  | [optional]
**seeks** | **array<string,mixed>[]** | Each time it was looked for elsewhere: &#x60;{ searches, around, fresh }&#x60; — leads asked for, and passages not read before that they brought. | [optional]
**follows** | **array<string,mixed>[]** | Each place it was sent to: &#x60;{ ref, from, state, passages }&#x60; - &#x60;opened&#x60;, &#x60;read&#x60; already, &#x60;empty&#x60;, &#x60;missing&#x60;. | [optional]
**calls** | **int** |  | [optional]
**search_ms** | **float** |  | [optional]
**model_ms** | **float** |  | [optional]
**lost** | **string** |  | [optional]

[[Back to Model list]](../../README.md#models) [[Back to API list]](../../README.md#endpoints) [[Back to README]](../../README.md)
