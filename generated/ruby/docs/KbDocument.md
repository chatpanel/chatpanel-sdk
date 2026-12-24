# ChatPanel::KbDocument

## Properties

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **id** | **String** |  |  |
| **title** | **String** |  |  |
| **pages** | **Integer** |  |  |
| **unread** | **Integer** | Pages past the reader&#39;s limit: in the file, not in the index (gateway 0.199.0+). | [optional] |
| **only** | **String** | The pages that were read, when only some were asked for. | [optional] |
| **tables** | [**KbDocumentTables**](KbDocumentTables.md) |  | [optional] |
| **guides** | [**Array&lt;KbGuide&gt;**](KbGuide.md) |  | [optional] |
| **doubts** | **Array&lt;Integer&gt;** | Pages of a PDF with a table the reader is not sure of. A model on this machine that sees is shown them when one can answer, in the background, and the document is read again with both readings: a table is laid out as the model saw it only where every figure is printed on the page. Who that model is: knowledge.setSight. | [optional] |
| **off_picture** | **Array&lt;Integer&gt;** | Pages whose words were read off a picture: a scan, or a page whose text layer is not words. | [optional] |
| **seen_pages** | [**Array&lt;KbDocumentSeenPagesInner&gt;**](KbDocumentSeenPagesInner.md) | Of them, those written out by the model the base names. | [optional] |
| **pictures** | [**KbDocumentPictures**](KbDocumentPictures.md) |  | [optional] |
| **chunks** | **Integer** | Passages. |  |
| **type** | **String** |  | [optional] |
| **source** | [**KbDocumentSource**](KbDocumentSource.md) |  | [optional] |
| **added_at** | **Integer** |  | [optional] |
| **work** | **String** | What it is a version of. | [optional] |
| **checked_at** | **Integer** | When the same content was last added again. | [optional] |
| **valid_from** | **Date** |  | [optional] |
| **valid_to** | **Date** | The first day it no longer holds. | [optional] |
| **tags** | **Array&lt;String&gt;** | The caller&#39;s own words for what it is — what &#x60;filters.tags&#x60;, a policy and &#x60;prefer&#x60; go by (gateway 0.207.0+). | [optional] |
| **proposed** | **Boolean** | Published, not adopted: it holds on no day (gateway 0.207.0+). | [optional] |
| **basis** | **String** | What its dates rest on (gateway 0.207.0+). | [optional] |
| **official** | **String** | Where it is published. | [optional] |
| **excluded** | **Boolean** |  | [optional] |
| **standing** | [**KbStanding**](KbStanding.md) |  | [optional] |
| **past** | **Boolean** | Another version holds now, or it has ended: kept, and left out of a search that does not ask for it. | [optional] |

## Example

```ruby
require 'chatpanel'

instance = ChatPanel::KbDocument.new(
  id: null,
  title: null,
  pages: null,
  unread: null,
  only: null,
  tables: null,
  guides: null,
  doubts: null,
  off_picture: null,
  seen_pages: null,
  pictures: null,
  chunks: null,
  type: null,
  source: null,
  added_at: null,
  work: null,
  checked_at: null,
  valid_from: null,
  valid_to: null,
  tags: null,
  proposed: null,
  basis: null,
  official: null,
  excluded: null,
  standing: null,
  past: null
)
```

