# KbCellCite

## Properties

Name | Type | Description | Notes
------------ | ------------- | ------------- | -------------
**id** | Option<**String**> |  | [optional]
**caption** | **String** |  | 
**how** | **How** |  (enum: ruled, markup, spacing) | 
**sure** | **bool** |  | 
**why** | Option<**Vec<String>**> |  | [optional]
**page** | Option<**i32**> |  | [optional]
**r#box** | Option<**Vec<f64>**> |  | [optional]
**of** | Option<**Vec<f64>**> |  | [optional]
**part** | Option<**Vec<i32>**> |  | [optional]
**cell** | Option<[**models::KbTableCell**](KbTableCell.md)> |  | [optional]
**row** | **Vec<String>** | The headings of its row, from the outermost in. | 
**column** | **Vec<String>** |  | 
**notes** | [**Vec<models::KbTableNote>**](KbTableNote.md) |  | 
**r#true** | Option<**Vec<std::collections::HashMap<String, serde_json::Value>>**> | When a note states the value: the cells that carry the note. | [optional]

[[Back to Model list]](../README.md#documentation-for-models) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to README]](../README.md)


