# KbDocument

## Properties

Name | Type | Description | Notes
------------ | ------------- | ------------- | -------------
**id** | **String** |  | 
**title** | **String** |  | 
**pages** | **i32** |  | 
**unread** | Option<**i32**> | Pages past the reader's limit: in the file, not in the index (gateway 0.199.0+). | [optional]
**only** | Option<**String**> | The pages that were read, when only some were asked for. | [optional]
**tables** | Option<[**models::KbDocumentTables**](KbDocumentTables.md)> |  | [optional]
**guides** | Option<[**Vec<models::KbGuide>**](KbGuide.md)> |  | [optional]
**doubts** | Option<**Vec<i32>**> | Pages of a PDF with a table the reader is not sure of. A model on this machine that sees is shown them when one can answer, in the background, and the document is read again with both readings: a table is laid out as the model saw it only where every figure is printed on the page. Who that model is: knowledge.setSight. | [optional]
**off_picture** | Option<**Vec<i32>**> | Pages whose words were read off a picture: a scan, or a page whose text layer is not words. | [optional]
**seen_pages** | Option<[**Vec<models::KbDocumentSeenPagesInner>**](KbDocumentSeenPagesInner.md)> | Of them, those written out by the model the base names. | [optional]
**pictures** | Option<[**models::KbDocumentPictures**](KbDocumentPictures.md)> |  | [optional]
**chunks** | **i32** | Passages. | 
**r#type** | Option<**String**> |  | [optional]
**source** | Option<[**models::KbDocumentSource**](KbDocumentSource.md)> |  | [optional]
**added_at** | Option<**i64**> |  | [optional]
**work** | Option<**String**> | What it is a version of. | [optional]
**checked_at** | Option<**i64**> | When the same content was last added again. | [optional]
**valid_from** | Option<**chrono::NaiveDate**> |  | [optional]
**valid_to** | Option<**chrono::NaiveDate**> | The first day it no longer holds. | [optional]
**tags** | Option<**Vec<String>**> | The caller's own words for what it is — what `filters.tags`, a policy and `prefer` go by (gateway 0.207.0+). | [optional]
**proposed** | Option<**bool**> | Published, not adopted: it holds on no day (gateway 0.207.0+). | [optional]
**basis** | Option<**String**> | What its dates rest on (gateway 0.207.0+). | [optional]
**official** | Option<**String**> | Where it is published. | [optional]
**excluded** | Option<**bool**> |  | [optional]
**standing** | Option<[**models::KbStanding**](KbStanding.md)> |  | [optional]
**past** | Option<**bool**> | Another version holds now, or it has ended: kept, and left out of a search that does not ask for it. | [optional]

[[Back to Model list]](../README.md#documentation-for-models) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to README]](../README.md)


