# KbExtractFrame

## Properties

Name | Type | Description | Notes
------------ | ------------- | ------------- | -------------
**r#type** | **Type** |  (enum: step, field, done, error) | 
**at** | Option<**At**> | On a `step`: it begins, or it is over. (enum: start, end) | [optional]
**title** | Option<**String**> | On a `step`: the field's name. | [optional]
**field** | Option<[**models::KbExtractFrameField**](KbExtractFrameField.md)> |  | [optional]
**step** | Option<**std::collections::HashMap<String, serde_json::Value>**> | `stage` (search, read, propose, confirm, seek) and what it was given and passed on; with `steps: text`, the `prompt` too. | [optional]
**report** | Option<**std::collections::HashMap<String, serde_json::Value>**> | On `done`. | [optional]
**reach** | Option<[**models::KbReach**](KbReach.md)> |  | [optional]
**next** | Option<**Vec<String>**> | On `done`: the fields not reached. | [optional]
**model** | Option<**String**> |  | [optional]
**error** | Option<**std::collections::HashMap<String, serde_json::Value>**> | On `error`: `message`. | [optional]

[[Back to Model list]](../README.md#documentation-for-models) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to README]](../README.md)


