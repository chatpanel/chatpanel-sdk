# ChatPanel::KbResearchResponseFamily

## Properties

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **title** | **String** | The tables&#39; title line; empty for a family of columns. |  |
| **columns** | **String** | The column headings after the first, lower-cased, for a family with no title. | [optional] |
| **doc** | **String** |  |  |
| **k** | **String** | The view key for links into the document, when this gateway signs them. | [optional] |
| **tables** | **Integer** | How many tables of the family were read. |  |
| **rows_only** | **Boolean** | Only the rows the question names are given (false: every table whole). |  |
| **groups** | [**Array&lt;KbResearchResponseFamilyGroupsInner&gt;**](KbResearchResponseFamilyGroupsInner.md) |  |  |

## Example

```ruby
require 'chatpanel'

instance = ChatPanel::KbResearchResponseFamily.new(
  title: null,
  columns: null,
  doc: null,
  k: null,
  tables: null,
  rows_only: null,
  groups: null
)
```

