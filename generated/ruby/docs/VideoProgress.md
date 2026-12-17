# ChatPanel::VideoProgress

## Properties

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **stage** | **String** |  | [optional] |
| **seconds** | **Float** | Seconds of the recording heard so far. | [optional] |
| **of** | **Float** | Its length in seconds, once known. | [optional] |
| **left** | **Float** | About how many seconds of work are left. | [optional] |

## Example

```ruby
require 'chatpanel'

instance = ChatPanel::VideoProgress.new(
  stage: null,
  seconds: null,
  of: null,
  left: null
)
```

