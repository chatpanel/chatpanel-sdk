# ChatPanel::KbPreferGroupOneOf

## Properties

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **tags** | **Array&lt;String&gt;** |  |  |
| **always** | **Boolean** | An extraction reads this step even when an earlier one answered — for what amends it. | [optional] |

## Example

```ruby
require 'chatpanel'

instance = ChatPanel::KbPreferGroupOneOf.new(
  tags: null,
  always: null
)
```

