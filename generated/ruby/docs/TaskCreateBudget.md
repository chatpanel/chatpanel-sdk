# ChatPanel::TaskCreateBudget

## Properties

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **steps** | **Integer** |  | [optional][default to 40] |
| **minutes** | **Integer** | Active minutes; time spent waiting on the person does not count. | [optional][default to 20] |

## Example

```ruby
require 'chatpanel'

instance = ChatPanel::TaskCreateBudget.new(
  steps: null,
  minutes: null
)
```

