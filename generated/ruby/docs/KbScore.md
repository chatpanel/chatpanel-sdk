# ChatPanel::KbScore

## Properties

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **rows** | [**Array&lt;KbScoreRowsInner&gt;**](KbScoreRowsInner.md) |  |  |
| **report** | **Hash&lt;String, Object&gt;** | &#x60;results&#x60; by kind, &#x60;found&#x60; (share of the known values), &#x60;right&#x60; (share of the fields), &#x60;lost&#x60; by stage. | [optional] |
| **change** | **Hash&lt;String, Object&gt;** | Against &#x60;before&#x60;: &#x60;fixed&#x60;, &#x60;broken&#x60;, &#x60;same&#x60;, and &#x60;ok&#x60; — nothing that was right is lost. | [optional] |

## Example

```ruby
require 'chatpanel'

instance = ChatPanel::KbScore.new(
  rows: null,
  report: null,
  change: null
)
```

