# ChatPanel::KbResearchResponseFamilyGroupsInner

## Properties

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **id** | **String** | The table&#39;s passage id. |  |
| **name** | **String** | What names its schedule: its lead-in lines (and, for columns, its own first heading). |  |
| **page** | **Integer** |  |  |
| **section** | **String** |  | [optional] |
| **cite** | **String** |  |  |
| **head** | **String** | The table&#39;s header row. | [optional] |
| **rows** | **Array&lt;String&gt;** | Its rows, cells joined by &#x60; | &#x60;, in the document&#39;s words. |  |
| **also** | [**Array&lt;KbResearchResponseFamilyGroupsInnerAlsoInner&gt;**](KbResearchResponseFamilyGroupsInnerAlsoInner.md) | The other schedules whose rows are the same. |  |

## Example

```ruby
require 'chatpanel'

instance = ChatPanel::KbResearchResponseFamilyGroupsInner.new(
  id: null,
  name: null,
  page: null,
  section: null,
  cite: null,
  head: null,
  rows: null,
  also: null
)
```

