# KbDocument

## Properties

Name | Type | Description | Notes
------------ | ------------- | ------------- | -------------
**id** | **string** |  |
**title** | **string** |  |
**pages** | **int** |  |
**unread** | **int** | Pages past the reader&#39;s limit: in the file, not in the index (gateway 0.199.0+). | [optional]
**only** | **string** | The pages that were read, when only some were asked for. | [optional]
**tables** | [**\ChatPanelSdk\Model\KbDocumentTables**](KbDocumentTables.md) |  | [optional]
**guides** | [**\ChatPanelSdk\Model\KbGuide[]**](KbGuide.md) |  | [optional]
**doubts** | **int[]** | Pages of a PDF with a table the reader is not sure of. A model on this machine that sees is shown them when one can answer, in the background, and the document is read again with both readings: a table is laid out as the model saw it only where every figure is printed on the page. Who that model is: knowledge.setSight. | [optional]
**off_picture** | **int[]** | Pages whose words were read off a picture: a scan, or a page whose text layer is not words. | [optional]
**seen_pages** | [**\ChatPanelSdk\Model\KbDocumentSeenPagesInner[]**](KbDocumentSeenPagesInner.md) | Of them, those written out by the model the base names. | [optional]
**pictures** | [**\ChatPanelSdk\Model\KbDocumentPictures**](KbDocumentPictures.md) |  | [optional]
**chunks** | **int** | Passages. |
**type** | **string** |  | [optional]
**source** | [**\ChatPanelSdk\Model\KbDocumentSource**](KbDocumentSource.md) |  | [optional]
**added_at** | **int** |  | [optional]
**work** | **string** | What it is a version of. | [optional]
**checked_at** | **int** | When the same content was last added again. | [optional]
**valid_from** | **\DateTime** |  | [optional]
**valid_to** | **\DateTime** | The first day it no longer holds. | [optional]
**tags** | **string[]** | The caller&#39;s own words for what it is — what &#x60;filters.tags&#x60;, a policy and &#x60;prefer&#x60; go by (gateway 0.207.0+). | [optional]
**proposed** | **bool** | Published, not adopted: it holds on no day (gateway 0.207.0+). | [optional]
**basis** | **string** | What its dates rest on (gateway 0.207.0+). | [optional]
**official** | **string** | Where it is published. | [optional]
**excluded** | **bool** |  | [optional]
**standing** | [**\ChatPanelSdk\Model\KbStanding**](KbStanding.md) |  | [optional]
**past** | **bool** | Another version holds now, or it has ended: kept, and left out of a search that does not ask for it. | [optional]

[[Back to Model list]](../../README.md#models) [[Back to API list]](../../README.md#endpoints) [[Back to README]](../../README.md)
