# ChatPanel.Sdk.Model.KbDocument

## Properties

Name | Type | Description | Notes
------------ | ------------- | ------------- | -------------
**Id** | **string** |  | 
**Title** | **string** |  | 
**Pages** | **int** |  | 
**Chunks** | **int** | Passages. | 
**Unread** | **int** | Pages past the reader&#39;s limit: in the file, not in the index (gateway 0.199.0+). | [optional] 
**Only** | **string** | The pages that were read, when only some were asked for. | [optional] 
**Tables** | [**KbDocumentTables**](KbDocumentTables.md) |  | [optional] 
**Guides** | [**List&lt;KbGuide&gt;**](KbGuide.md) |  | [optional] 
**Doubts** | **List&lt;int&gt;** | Pages of a PDF with a table the reader is not sure of. A model on this machine that sees is shown them when one can answer, in the background, and the document is read again with both readings: a table is laid out as the model saw it only where every figure is printed on the page. Who that model is: knowledge.setSight. | [optional] 
**OffPicture** | **List&lt;int&gt;** | Pages whose words were read off a picture: a scan, or a page whose text layer is not words. | [optional] 
**SeenPages** | [**List&lt;KbDocumentSeenPagesInner&gt;**](KbDocumentSeenPagesInner.md) | Of them, those written out by the model the base names. | [optional] 
**Pictures** | [**KbDocumentPictures**](KbDocumentPictures.md) |  | [optional] 
**Type** | **string** |  | [optional] 
**Source** | [**KbDocumentSource**](KbDocumentSource.md) |  | [optional] 
**AddedAt** | **long** |  | [optional] 
**Work** | **string** | What it is a version of. | [optional] 
**CheckedAt** | **long** | When the same content was last added again. | [optional] 
**ValidFrom** | **DateOnly** |  | [optional] 
**ValidTo** | **DateOnly** | The first day it no longer holds. | [optional] 
**Tags** | **List&lt;string&gt;** | The caller&#39;s own words for what it is — what &#x60;filters.tags&#x60;, a policy and &#x60;prefer&#x60; go by (gateway 0.207.0+). | [optional] 
**Proposed** | **bool** | Published, not adopted: it holds on no day (gateway 0.207.0+). | [optional] 
**Basis** | **string** | What its dates rest on (gateway 0.207.0+). | [optional] 
**Official** | **string** | Where it is published. | [optional] 
**Excluded** | **bool** |  | [optional] 
**Standing** | [**KbStanding**](KbStanding.md) |  | [optional] 
**Past** | **bool** | Another version holds now, or it has ended: kept, and left out of a search that does not ask for it. | [optional] 

[[Back to Model list]](../../README.md#documentation-for-models) [[Back to API list]](../../README.md#documentation-for-api-endpoints) [[Back to README]](../../README.md)

