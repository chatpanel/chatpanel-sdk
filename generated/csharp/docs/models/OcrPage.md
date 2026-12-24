# ChatPanel.Sdk.Model.OcrPage

## Properties

Name | Type | Description | Notes
------------ | ------------- | ------------- | -------------
**Page** | **int** |  | 
**Text** | **string** | Markdown, each table where it stood. | 
**Tables** | **List&lt;Dictionary&lt;string, Object&gt;&gt;** | The page&#39;s tables as data: &#x60;rows&#x60; and &#x60;cols&#x60; (how many), &#x60;head&#x60; (how many rows are the heading) and &#x60;cells&#x60;, each &#x60;{ r, c, rs?, cs?, text }&#x60;. | [optional] 
**Error** | **string** | Why this page has no text. | [optional] 

[[Back to Model list]](../../README.md#documentation-for-models) [[Back to API list]](../../README.md#documentation-for-api-endpoints) [[Back to README]](../../README.md)

