# KbScore

## Properties

Name | Type | Description | Notes
------------ | ------------- | ------------- | -------------
**rows** | [**Vec<models::KbScoreRowsInner>**](KbScoreRowsInner.md) |  | 
**report** | Option<**std::collections::HashMap<String, serde_json::Value>**> | `results` by kind, `found` (share of the known values), `right` (share of the fields), `lost` by stage. | [optional]
**change** | Option<**std::collections::HashMap<String, serde_json::Value>**> | Against `before`: `fixed`, `broken`, `same`, and `ok` — nothing that was right is lost. | [optional]

[[Back to Model list]](../README.md#documentation-for-models) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to README]](../README.md)


