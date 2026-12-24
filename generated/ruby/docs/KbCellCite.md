# ChatPanel::KbCellCite

## Properties

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **id** | **String** |  | [optional] |
| **caption** | **String** |  |  |
| **how** | **String** | As on the table (KbTable). |  |
| **sure** | **Boolean** |  |  |
| **why** | **Array&lt;String&gt;** |  | [optional] |
| **page** | **Integer** |  | [optional] |
| **box** | **Array&lt;Float&gt;** |  | [optional] |
| **of** | **Array&lt;Float&gt;** |  | [optional] |
| **part** | **Array&lt;Integer&gt;** |  | [optional] |
| **cell** | [**KbTableCell**](KbTableCell.md) |  | [optional] |
| **row** | **Array&lt;String&gt;** | The headings of its row, from the outermost in. |  |
| **column** | **Array&lt;String&gt;** |  |  |
| **notes** | [**Array&lt;KbTableNote&gt;**](KbTableNote.md) |  |  |
| **_true** | **Array&lt;Hash&lt;String, Object&gt;&gt;** | When a note states the value: the cells that carry the note. | [optional] |

## Example

```ruby
require 'chatpanel'

instance = ChatPanel::KbCellCite.new(
  id: null,
  caption: null,
  how: null,
  sure: null,
  why: null,
  page: null,
  box: null,
  of: null,
  part: null,
  cell: null,
  row: null,
  column: null,
  notes: null,
  _true: null
)
```

