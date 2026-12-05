# ChatPanel::ContextEdit

## Properties

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **name** | **String** |  | [optional] |
| **color** | **String** |  | [optional] |
| **about** | **String** |  | [optional] |
| **keywords** | **Array&lt;String&gt;** |  | [optional] |
| **instructions** | **String** |  | [optional] |
| **mcp_servers** | **Array&lt;String&gt;** |  | [optional] |
| **skills** | **Array&lt;String&gt;** |  | [optional] |
| **no_access** | **String** | Needs the manage role. | [optional] |
| **agents** | **Array&lt;String&gt;** | Needs the manage role. | [optional] |

## Example

```ruby
require 'chatpanel'

instance = ChatPanel::ContextEdit.new(
  name: null,
  color: null,
  about: null,
  keywords: null,
  instructions: null,
  mcp_servers: null,
  skills: null,
  no_access: null,
  agents: null
)
```

