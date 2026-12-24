
# KbDocument

## Properties
| Name | Type | Description | Notes |
| ------------ | ------------- | ------------- | ------------- |
| **id** | **kotlin.String** |  |  |
| **title** | **kotlin.String** |  |  |
| **pages** | **kotlin.Int** |  |  |
| **chunks** | **kotlin.Int** | Passages. |  |
| **unread** | **kotlin.Int** | Pages past the reader&#39;s limit: in the file, not in the index (gateway 0.199.0+). |  [optional] |
| **only** | **kotlin.String** | The pages that were read, when only some were asked for. |  [optional] |
| **tables** | [**KbDocumentTables**](KbDocumentTables.md) |  |  [optional] |
| **guides** | [**kotlin.collections.List&lt;KbGuide&gt;**](KbGuide.md) |  |  [optional] |
| **doubts** | **kotlin.collections.List&lt;kotlin.Int&gt;** | Pages of a PDF with a table the reader is not sure of. A model on this machine that sees is shown them when one can answer, in the background, and the document is read again with both readings: a table is laid out as the model saw it only where every figure is printed on the page. Who that model is: knowledge.setSight. |  [optional] |
| **offPicture** | **kotlin.collections.List&lt;kotlin.Int&gt;** | Pages whose words were read off a picture: a scan, or a page whose text layer is not words. |  [optional] |
| **seenPages** | [**kotlin.collections.List&lt;KbDocumentSeenPagesInner&gt;**](KbDocumentSeenPagesInner.md) | Of them, those written out by the model the base names. |  [optional] |
| **pictures** | [**KbDocumentPictures**](KbDocumentPictures.md) |  |  [optional] |
| **type** | **kotlin.String** |  |  [optional] |
| **source** | [**KbDocumentSource**](KbDocumentSource.md) |  |  [optional] |
| **addedAt** | **kotlin.Long** |  |  [optional] |
| **work** | **kotlin.String** | What it is a version of. |  [optional] |
| **checkedAt** | **kotlin.Long** | When the same content was last added again. |  [optional] |
| **validFrom** | [**java.time.LocalDate**](java.time.LocalDate.md) |  |  [optional] |
| **validTo** | [**java.time.LocalDate**](java.time.LocalDate.md) | The first day it no longer holds. |  [optional] |
| **tags** | **kotlin.collections.List&lt;kotlin.String&gt;** | The caller&#39;s own words for what it is — what &#x60;filters.tags&#x60;, a policy and &#x60;prefer&#x60; go by (gateway 0.207.0+). |  [optional] |
| **proposed** | **kotlin.Boolean** | Published, not adopted: it holds on no day (gateway 0.207.0+). |  [optional] |
| **basis** | **kotlin.String** | What its dates rest on (gateway 0.207.0+). |  [optional] |
| **official** | **kotlin.String** | Where it is published. |  [optional] |
| **excluded** | **kotlin.Boolean** |  |  [optional] |
| **standing** | [**KbStanding**](KbStanding.md) |  |  [optional] |
| **past** | **kotlin.Boolean** | Another version holds now, or it has ended: kept, and left out of a search that does not ask for it. |  [optional] |



