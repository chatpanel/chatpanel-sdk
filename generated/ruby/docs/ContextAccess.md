# ChatPanel::ContextAccess

## Properties

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **agents** | **Array&lt;String&gt;** | Agents that may find and use it, by name; null &#x3D; none. | [optional] |
| **people** | **Hash&lt;String, String&gt;** | A person&#39;s id or &#x60;group:&lt;id&gt;&#x60; → role. | [optional] |
| **no_access** | **String** | What a viewer sees of a ref they cannot open in its own system. | [optional] |

## Example

```ruby
require 'chatpanel'

instance = ChatPanel::ContextAccess.new(
  agents: null,
  people: null,
  no_access: null
)
```

