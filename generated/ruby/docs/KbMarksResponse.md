# ChatPanel::KbMarksResponse

## Properties

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **changed** | **Array&lt;String&gt;** | Document ids. |  |
| **missing** | **Array&lt;String&gt;** | Ids and addresses that name no document here. |  |
| **kb** | [**KbStatus**](KbStatus.md) |  | [optional] |

## Example

```ruby
require 'chatpanel'

instance = ChatPanel::KbMarksResponse.new(
  changed: null,
  missing: null,
  kb: null
)
```

