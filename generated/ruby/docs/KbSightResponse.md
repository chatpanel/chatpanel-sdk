# ChatPanel::KbSightResponse

## Properties

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **sight** | [**KbSight**](KbSight.md) |  |  |
| **by** | **String** | The model that would be asked now; &#39;&#39; when none can. |  |
| **waiting** | **Integer** | Pages still to be shown to it. |  |

## Example

```ruby
require 'chatpanel'

instance = ChatPanel::KbSightResponse.new(
  sight: null,
  by: null,
  waiting: null
)
```

