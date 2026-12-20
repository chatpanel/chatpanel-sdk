# KbFilters

## Properties

Name | Type | Description | Notes
------------ | ------------- | ------------- | -------------
**pages** | **int[]** |  | [optional]
**label** | **string** |  | [optional]
**section** | **string** |  | [optional]
**form** | **string** |  | [optional]
**types** | **string[]** |  | [optional]
**docs** | **string[]** |  | [optional]
**not_docs** | **string[]** | Never these (gateway 0.207.0+). | [optional]
**tags** | **string[]** | Only documents with one of these tags (gateway 0.207.0+). | [optional]
**not_tags** | **string[]** | Never documents with one of these tags (gateway 0.207.0+). | [optional]
**policy** | **string** | &#x60;off&#x60;: look past the base&#39;s saved policy (gateway 0.207.0+). | [optional] [default to 'on']
**as_of** | **\DateTime** | Read each document&#39;s version that held on this day (gateway 0.203.0+); without it, the one that holds now. | [optional]
**versions** | **string** | &#x60;all&#x60;: every version, the past ones marked &#x60;past&#x60; (gateway 0.203.0+). | [optional] [default to 'current']

[[Back to Model list]](../../README.md#models) [[Back to API list]](../../README.md#endpoints) [[Back to README]](../../README.md)
