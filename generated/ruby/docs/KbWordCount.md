# ChatPanel::KbWordCount

## Properties

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **word** | **String** |  |  |
| **places** | **Integer** | How often it stands in the passages. |  |
| **pages** | **Integer** | On how many pages. |  |
| **_true** | **Array&lt;Integer&gt;** | The first of those pages. | [optional] |
| **forms** | [**Array&lt;KbWordCountFormsInner&gt;**](KbWordCountFormsInner.md) | The word with what is joined to it (&#x60;LR3&#x60;, &#x60;LR3-40 (M)&#x60;), the most frequent first. |  |
| **more** | **Integer** | Forms not listed. | [optional] |

## Example

```ruby
require 'chatpanel'

instance = ChatPanel::KbWordCount.new(
  word: null,
  places: null,
  pages: null,
  _true: null,
  forms: null,
  more: null
)
```

