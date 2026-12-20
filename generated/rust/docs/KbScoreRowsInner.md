# KbScoreRowsInner

## Properties

Name | Type | Description | Notes
------------ | ------------- | ------------- | -------------
**id** | **String** |  | 
**result** | **Result** |  (enum: right, partial, wrong, missed, invented, error, not_run) | 
**missing** | Option<**Vec<std::collections::HashMap<String, serde_json::Value>>**> | `{ value, lost, why?, rank? }` for each value not given. | [optional]
**wrong** | Option<**Vec<serde_json::Value>**> | Values given that are not among the known ones. | [optional]

[[Back to Model list]](../README.md#documentation-for-models) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to README]](../README.md)


