# ChatPanel::HistoryIndexSweep200Response

## Properties

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **ok** | **Boolean** |  |  |
| **applied** | **Boolean** |  |  |
| **orphans** | **Hash&lt;String, Integer&gt;** |  |  |
| **ambiguous** | **Hash&lt;String, Integer&gt;** |  |  |
| **skipped** | **Array&lt;String&gt;** |  |  |

## Example

```ruby
require 'chatpanel'

instance = ChatPanel::HistoryIndexSweep200Response.new(
  ok: null,
  applied: null,
  orphans: null,
  ambiguous: null,
  skipped: null
)
```

