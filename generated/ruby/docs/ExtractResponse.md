# ChatPanel::ExtractResponse

## Properties

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **hash** | **String** | SHA-256 of the bytes — the document&#39;s identity for page calls. |  |
| **type** | **String** | What the bytes are: pdf, docx, xlsx, pptx, odt, ods, odp, md, txt, csv, html. |  |
| **pages** | **Integer** |  |  |
| **title** | **String** | The document&#39;s own title, when it declares one; else empty. | [optional] |
| **scanned** | **Boolean** | A PDF with no text layer: its pages are empty and need OCR: &#x60;/v1/ocr&#x60; reads them. | [optional] |
| **page** | **Integer** | Present on a page call. | [optional] |
| **text** | **String** | The page&#39;s text, on a page call. May be empty. With &#x60;markdown&#x60;, headings are Markdown (&#x60;## Section&#x60;). | [optional] |
| **markdown** | **Boolean** | The pages&#39; headings are written as Markdown (&#x60;##&#x60;, &#x60;###&#x60; …) — a PDF&#39;s headings found by size, by its own outline and by numbered titles; its running headers and footers are left out of the text. Absent: plain text. | [optional] |
| **labels** | **Array&lt;String&gt;** | Per page, the page number printed on it (&#x60;&#39;17&#39;&#x60;, &#x60;&#39;iv&#39;&#x60;), read from its running header or footer; &#x60;null&#x60; where none is printed. Index 0 is page 1. | [optional] |
| **outline** | [**Array&lt;ExtractOutlineEntry&gt;**](ExtractOutlineEntry.md) | The document&#39;s own outline (a PDF&#39;s bookmarks), two levels deep. | [optional] |
| **provider** | **String** | &#x60;chatpanel-extract&#x60;. |  |
| **ms** | **Float** |  |  |

## Example

```ruby
require 'chatpanel'

instance = ChatPanel::ExtractResponse.new(
  hash: null,
  type: null,
  pages: null,
  title: null,
  scanned: null,
  page: null,
  text: null,
  markdown: null,
  labels: null,
  outline: null,
  provider: null,
  ms: null
)
```

