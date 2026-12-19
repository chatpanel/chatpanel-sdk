# ChatPanel::TaskNeed

## Properties

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **id** | **String** | Answer with this as needId. |  |
| **kind** | **String** |  |  |
| **prompt** | **String** |  |  |
| **url** | **String** |  | [optional] |
| **commit** | **String** | An approval&#39;s kind of commit (null on other asks, and on approvals from before 0.189.0). | [optional] |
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
  commit: null,
  expires_at: null,
  choices: null
)
```

