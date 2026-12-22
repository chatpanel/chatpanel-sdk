# KbResearchResponseFamily

## Properties

Name | Type | Description | Notes
------------ | ------------- | ------------- | -------------
**title** | **String** | The tables' title line; empty for a family of columns. | 
**columns** | Option<**String**> | The column headings after the first, lower-cased, for a family with no title. | [optional]
**doc** | **String** |  | 
**k** | Option<**String**> | The view key for links into the document, when this gateway signs them. | [optional]
**tables** | **i32** | How many tables of the family were read. | 
**rows_only** | **bool** | Only the rows the question names are given (false: every table whole). | 
**groups** | [**Vec<models::KbResearchResponseFamilyGroupsInner>**](KbResearchResponseFamilyGroupsInner.md) |  | 

[[Back to Model list]](../README.md#documentation-for-models) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to README]](../README.md)


