# ChatPanel::KnowledgeSyncRequest

## Properties

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **path** | **String** | The folder (absolute |  |
| **include** | **Array&lt;String&gt;** | Only these file types, e.g. [\&quot;md\&quot;, \&quot;pdf\&quot;]. | [optional] |
| **name** | **String** | The base&#39;s name when the sync makes it. | [optional] |

## Example

```ruby
require 'chatpanel'

instance = ChatPanel::KnowledgeSyncRequest.new(
  path: null,
  include: null,
  name: null
)
```

