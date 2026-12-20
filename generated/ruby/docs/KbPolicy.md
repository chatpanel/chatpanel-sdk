# ChatPanel::KbPolicy

## Properties

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **tags** | **Array&lt;String&gt;** |  | [optional] |
| **not_tags** | **Array&lt;String&gt;** |  | [optional] |
| **docs** | **Array&lt;String&gt;** |  | [optional] |
| **not_docs** | **Array&lt;String&gt;** |  | [optional] |
| **prefer** | [**Array&lt;KbPreferGroup&gt;**](KbPreferGroup.md) | The order of authority, the first step the most authoritative. | [optional] |

## Example

```ruby
require 'chatpanel'

instance = ChatPanel::KbPolicy.new(
  tags: null,
  not_tags: null,
  docs: null,
  not_docs: null,
  prefer: null
)
```

