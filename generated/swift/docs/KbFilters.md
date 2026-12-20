# KbFilters

## Properties
Name | Type | Description | Notes
------------ | ------------- | ------------- | -------------
**pages** | **[Int]** |  | [optional] 
**label** | **String** |  | [optional] 
**section** | **String** |  | [optional] 
**form** | **String** |  | [optional] 
**types** | **[String]** |  | [optional] 
**docs** | **[String]** |  | [optional] 
**notDocs** | **[String]** | Never these (gateway 0.207.0+). | [optional] 
**tags** | **[String]** | Only documents with one of these tags (gateway 0.207.0+). | [optional] 
**notTags** | **[String]** | Never documents with one of these tags (gateway 0.207.0+). | [optional] 
**policy** | **String** | &#x60;off&#x60;: look past the base&#39;s saved policy (gateway 0.207.0+). | [optional] [default to .on]
**asOf** | **Date** | Read each document&#39;s version that held on this day (gateway 0.203.0+); without it, the one that holds now. | [optional] 
**versions** | **String** | &#x60;all&#x60;: every version, the past ones marked &#x60;past&#x60; (gateway 0.203.0+). | [optional] [default to .current]

[[Back to Model list]](../README.md#documentation-for-models) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to README]](../README.md)


