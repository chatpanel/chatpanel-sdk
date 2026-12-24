# ChatPanel::OcrPage

## Properties

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **page** | **Integer** |  |  |
| **text** | **String** | Markdown, each table where it stood. |  |
| **tables** | **Array&lt;Hash&lt;String, Object&gt;&gt;** | The page&#39;s tables as data: &#x60;rows&#x60; and &#x60;cols&#x60; (how many), &#x60;head&#x60; (how many rows are the heading) and &#x60;cells&#x60;, each &#x60;{ r, c, rs?, cs?, text }&#x60;. | [optional] |
| **error** | **String** | Why this page has no text. | [optional] |

## Example

```ruby
require 'chatpanel'

instance = ChatPanel::OcrPage.new(
  page: null,
  text: null,
  tables: null,
  error: null
)
```

