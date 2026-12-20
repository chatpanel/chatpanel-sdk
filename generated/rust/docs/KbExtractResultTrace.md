# KbExtractResultTrace

## Properties

Name | Type | Description | Notes
------------ | ------------- | ------------- | -------------
**queries** | Option<**Vec<String>**> |  | [optional]
**read** | Option<**Vec<String>**> |  | [optional]
**rounds** | Option<**i32**> |  | [optional]
**seeks** | Option<**Vec<std::collections::HashMap<String, serde_json::Value>>**> | Each time it was looked for elsewhere: `{ searches, around, fresh }` — leads asked for, and passages not read before that they brought. | [optional]
**follows** | Option<**Vec<std::collections::HashMap<String, serde_json::Value>>**> | Each place it was sent to: `{ ref, from, state, passages }` - `opened`, `read` already, `empty`, `missing`. | [optional]
**calls** | Option<**i32**> |  | [optional]
**search_ms** | Option<**f64**> |  | [optional]
**model_ms** | Option<**f64**> |  | [optional]
**lost** | Option<**String**> |  | [optional]

[[Back to Model list]](../README.md#documentation-for-models) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to README]](../README.md)


