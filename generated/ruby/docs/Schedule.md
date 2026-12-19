# ChatPanel::Schedule

## Properties

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **kind** | **String** |  |  |
| **at** | **Integer** |  | [optional] |
| **every_ms** | **Integer** |  | [optional] |
| **hour** | **Integer** |  | [optional] |
| **minute** | **Integer** |  | [optional] |
| **weekday** | **Integer** |  | [optional] |
| **weekdays_only** | **Boolean** |  | [optional] |
| **expr** | **String** |  | [optional] |

## Example

```ruby
require 'chatpanel'

instance = ChatPanel::Schedule.new(
  kind: null,
  at: null,
  every_ms: null,
  hour: null,
  minute: null,
  weekday: null,
  weekdays_only: null,
  expr: null
)
```

