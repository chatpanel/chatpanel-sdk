# KbTable

## Properties

Name | Type | Description | Notes
------------ | ------------- | ------------- | -------------
**id** | **string** | &#x60;p2862.1&#x60;: its page, and its place there. | [optional]
**page** | **int** |  | [optional]
**caption** | **string** |  | [optional]
**rows** | **int** |  |
**cols** | **int** |  |
**head** | **int** | How many of its first rows are headings. |
**cells** | [**\ChatPanelSdk\Model\KbTableCell[]**](KbTableCell.md) |  |
**notes** | [**\ChatPanelSdk\Model\KbTableNote[]**](KbTableNote.md) |  | [optional]
**how** | **string** | What its cells were known by: drawn lines, the file&#39;s own markup, or only words lined up by spaces. |
**sure** | **bool** | The reading was checked and held. |
**why** | **string[]** | What did not hold, when it is not sure. | [optional]
**box** | **float[]** | Where it stands on the page: left, bottom, right, top, in the page&#39;s points (a PDF). | [optional]
**of** | **float[]** | The size of that page. | [optional]
**part** | **int[]** | &#x60;[2, 3]&#x60;: the second of three pages it goes over. | [optional]
**first** | **string** | The id of its first part. | [optional]

[[Back to Model list]](../../README.md#models) [[Back to API list]](../../README.md#endpoints) [[Back to README]](../../README.md)
