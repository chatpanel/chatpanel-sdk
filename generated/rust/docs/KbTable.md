# KbTable

## Properties

Name | Type | Description | Notes
------------ | ------------- | ------------- | -------------
**id** | Option<**String**> | `p2862.1`: its page, and its place there. | [optional]
**page** | Option<**i32**> |  | [optional]
**caption** | Option<**String**> |  | [optional]
**rows** | **i32** |  | 
**cols** | **i32** |  | 
**head** | **i32** | How many of its first rows are headings. | 
**cells** | [**Vec<models::KbTableCell>**](KbTableCell.md) |  | 
**notes** | Option<[**Vec<models::KbTableNote>**](KbTableNote.md)> |  | [optional]
**how** | **String** | What its cells were known by: `ruled` drawn lines, `across` lines drawn only under its rows, `spaced` or `spacing` words lined up with white between them, `markup` the file's own, `seen` its layout from a model on this machine that was shown the page, every figure of it found in the page's own print. More may come. | 
**sure** | **bool** | The reading was checked and held. | 
**why** | Option<**Vec<String>**> | What did not hold, when it is not sure. | [optional]
**r#box** | Option<**Vec<f64>**> | Where it stands on the page: left, bottom, right, top, in the page's points (a PDF). | [optional]
**of** | Option<**Vec<f64>**> | The size of that page. | [optional]
**part** | Option<**Vec<i32>**> | `[2, 3]`: the second of three pages it goes over. | [optional]
**first** | Option<**String**> | The id of its first part. | [optional]

[[Back to Model list]](../README.md#documentation-for-models) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to README]](../README.md)


