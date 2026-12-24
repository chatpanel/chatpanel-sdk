# ChatPanel.Sdk.Model.ExtractResponse

## Properties

Name | Type | Description | Notes
------------ | ------------- | ------------- | -------------
**Hash** | **string** | SHA-256 of the bytes — the document&#39;s identity for page calls. | 
**Type** | **string** | What the bytes are: pdf, docx, xlsx, pptx, odt, ods, odp, md, txt, csv, html. | 
**Pages** | **int** |  | 
**Provider** | **string** | &#x60;chatpanel-extract&#x60;. | 
**Ms** | **decimal** |  | 
**Title** | **string** | The document&#39;s own title, when it declares one; else empty. | [optional] 
**Scanned** | **bool** | A PDF with no text layer: its pages are empty and need OCR: &#x60;/v1/ocr&#x60; reads them. | [optional] 
**Page** | **int** | Present on a page call. | [optional] 
**Text** | **string** | The page&#39;s text, on a page call. May be empty. With &#x60;markdown&#x60;, headings are Markdown (&#x60;## Section&#x60;). | [optional] 
**Markdown** | **bool** | The pages&#39; headings are written as Markdown (&#x60;##&#x60;, &#x60;###&#x60; …) — a PDF&#39;s headings found by size, by its own outline and by numbered titles; its running headers and footers are left out of the text. Absent: plain text. | [optional] 
**Labels** | **List&lt;string&gt;** | Per page, the page number printed on it (&#x60;&#39;17&#39;&#x60;, &#x60;&#39;iv&#39;&#x60;), read from its running header or footer; &#x60;null&#x60; where none is printed. Index 0 is page 1. | [optional] 
**Outline** | [**List&lt;ExtractOutlineEntry&gt;**](ExtractOutlineEntry.md) | The document&#39;s own outline (a PDF&#39;s bookmarks), two levels deep. | [optional] 

[[Back to Model list]](../../README.md#documentation-for-models) [[Back to API list]](../../README.md#documentation-for-api-endpoints) [[Back to README]](../../README.md)

