# KbFilters

## Properties

Name | Type | Description | Notes
------------ | ------------- | ------------- | -------------
**pages** | Option<**Vec<i32>**> |  | [optional]
**label** | Option<**String**> |  | [optional]
**section** | Option<**String**> |  | [optional]
**form** | Option<**Form**> |  (enum: prose, list, table) | [optional]
**types** | Option<**Vec<String>**> |  | [optional]
**docs** | Option<**Vec<String>**> |  | [optional]
**not_docs** | Option<**Vec<String>**> | Never these (gateway 0.207.0+). | [optional]
**tags** | Option<**Vec<String>**> | Only documents with one of these tags (gateway 0.207.0+). | [optional]
**not_tags** | Option<**Vec<String>**> | Never documents with one of these tags (gateway 0.207.0+). | [optional]
**policy** | Option<**Policy**> | `off`: look past the base's saved policy (gateway 0.207.0+). (enum: on, off) | [optional][default to On]
**as_of** | Option<**chrono::NaiveDate**> | Read each document's version that held on this day (gateway 0.203.0+); without it, the one that holds now. | [optional]
**versions** | Option<**Versions**> | `all`: every version, the past ones marked `past` (gateway 0.203.0+). (enum: current, all) | [optional][default to Current]

[[Back to Model list]](../README.md#documentation-for-models) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to README]](../README.md)


