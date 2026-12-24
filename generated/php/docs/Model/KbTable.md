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
**how** | **string** | What its cells were known by: &#x60;ruled&#x60; drawn lines, &#x60;across&#x60; lines drawn only under its rows, &#x60;spaced&#x60; or &#x60;spacing&#x60; words lined up with white between them, &#x60;markup&#x60; the file&#39;s own, &#x60;seen&#x60; its layout from a model on this machine that was shown the page, every figure of it found in the page&#39;s own print. More may come. |
**sure** | **bool** | The reading was checked and held. |
**why** | **string[]** | What did not hold, when it is not sure. | [optional]
**box** | **float[]** | Where it stands on the page: left, bottom, right, top, in the page&#39;s points (a PDF). | [optional]
**of** | **float[]** | The size of that page. | [optional]
**part** | **int[]** | &#x60;[2, 3]&#x60;: the second of three pages it goes over. | [optional]
**first** | **string** | The id of its first part. | [optional]

[[Back to Model list]](../../README.md#models) [[Back to API list]](../../README.md#endpoints) [[Back to README]](../../README.md)
