# ChatPanel::KbTable

## Properties

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **id** | **String** | &#x60;p2862.1&#x60;: its page, and its place there. | [optional] |
| **page** | **Integer** |  | [optional] |
| **caption** | **String** |  | [optional] |
| **rows** | **Integer** |  |  |
| **cols** | **Integer** |  |  |
| **head** | **Integer** | How many of its first rows are headings. |  |
| **cells** | [**Array&lt;KbTableCell&gt;**](KbTableCell.md) |  |  |
| **notes** | [**Array&lt;KbTableNote&gt;**](KbTableNote.md) |  | [optional] |
| **how** | **String** | What its cells were known by: drawn lines, the file&#39;s own markup, or only words lined up by spaces. |  |
| **sure** | **Boolean** | The reading was checked and held. |  |
| **why** | **Array&lt;String&gt;** | What did not hold, when it is not sure. | [optional] |
| **box** | **Array&lt;Float&gt;** | Where it stands on the page: left, bottom, right, top, in the page&#39;s points (a PDF). | [optional] |
| **of** | **Array&lt;Float&gt;** | The size of that page. | [optional] |
| **part** | **Array&lt;Integer&gt;** | &#x60;[2, 3]&#x60;: the second of three pages it goes over. | [optional] |
| **first** | **String** | The id of its first part. | [optional] |

## Example

```ruby
require 'chatpanel'

instance = ChatPanel::KbTable.new(
  id: null,
  page: null,
  caption: null,
  rows: null,
  cols: null,
  head: null,
  cells: null,
  notes: null,
  how: null,
  sure: null,
  why: null,
  box: null,
  of: null,
  part: null,
  first: null
)
```

