# ChatPanel::ContextChunkSource

## Properties

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **type** | **String** | kb, web, bedrock, gw. |  |
| **provider** | **String** | The base id, the engine, the provider id. |  |
| **uri** | **String** | kb://&lt;base&gt;/&lt;passage&gt;, a web url, an s3:// location. | [optional] |
| **name** | **String** |  | [optional] |
| **gateway** | **String** | The other gateway that answered, when one did. | [optional] |

## Example

```ruby
require 'chatpanel'

instance = ChatPanel::ContextChunkSource.new(
  type: null,
  provider: null,
  uri: null,
  name: null,
  gateway: null
)
```

