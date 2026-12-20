# ChatPanel.Sdk.Model.KbFilters
Structure filters (gateway 0.147.0): only passages on pages [from, to], with a printed page label, in a section whose path contains a string, of one form, in documents of these types.

## Properties

Name | Type | Description | Notes
------------ | ------------- | ------------- | -------------
**Pages** | **List&lt;int&gt;** |  | [optional] 
**Label** | **string** |  | [optional] 
**Section** | **string** |  | [optional] 
**Form** | **string** |  | [optional] 
**Types** | **List&lt;string&gt;** |  | [optional] 
**Docs** | **List&lt;string&gt;** |  | [optional] 
**NotDocs** | **List&lt;string&gt;** | Never these (gateway 0.207.0+). | [optional] 
**Tags** | **List&lt;string&gt;** | Only documents with one of these tags (gateway 0.207.0+). | [optional] 
**NotTags** | **List&lt;string&gt;** | Never documents with one of these tags (gateway 0.207.0+). | [optional] 
**Policy** | **string** | &#x60;off&#x60;: look past the base&#39;s saved policy (gateway 0.207.0+). | [optional] [default to PolicyEnum.On]
**AsOf** | **DateOnly** | Read each document&#39;s version that held on this day (gateway 0.203.0+); without it, the one that holds now. | [optional] 
**Versions** | **string** | &#x60;all&#x60;: every version, the past ones marked &#x60;past&#x60; (gateway 0.203.0+). | [optional] [default to VersionsEnum.Current]

[[Back to Model list]](../../README.md#documentation-for-models) [[Back to API list]](../../README.md#documentation-for-api-endpoints) [[Back to README]](../../README.md)

