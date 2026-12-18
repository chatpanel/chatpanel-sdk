# ChatPanel::TaskNeed

## Properties

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **id** | **String** | Answer with this as needId. |  |
| **kind** | **String** |  |  |
| **prompt** | **String** |  |  |
| **url** | **String** |  | [optional] |
| **expires_at** | **Integer** |  |  |
| **choices** | [**Array&lt;TaskChoice&gt;**](TaskChoice.md) |  | [optional] |

## Example

```ruby
require 'chatpanel'

instance = ChatPanel::TaskNeed.new(
  id: null,
  kind: null,
  prompt: null,
  url: null,
  expires_at: null,
  choices: null
)
```

