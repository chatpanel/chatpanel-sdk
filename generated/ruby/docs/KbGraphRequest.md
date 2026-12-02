# ChatPanel::KbGraphRequest

## Properties

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **node** | **String** | A name, a defined term, a section or a topic — or a passage id as a search prints it (&#x60;d3f2a1b4c5d6#12&#x60;). |  |
| **to** | **String** | A second node: the path from &#x60;node&#x60; to it. | [optional] |
| **query** | **String** | The question the walk is for (since 0.149.0): &#x60;passages&#x60; and &#x60;next&#x60; are ranked toward it. | [optional] |
| **hops** | **Integer** |  | [optional][default to 1] |
| **kinds** | **Array&lt;String&gt;** |  | [optional] |
| **limit** | **Integer** |  | [optional][default to 20] |

## Example

```ruby
require 'chatpanel'

instance = ChatPanel::KbGraphRequest.new(
  node: null,
  to: null,
  query: null,
  hops: null,
  kinds: null,
  limit: null
)
```

