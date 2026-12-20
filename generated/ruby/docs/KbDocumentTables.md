# ChatPanel::KbDocumentTables

## Properties

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **read** | **Integer** |  |  |
| **doubted** | **Integer** |  |  |
| **how** | **Hash&lt;String, Integer&gt;** | How many were known by &#x60;ruled&#x60; lines, &#x60;markup&#x60; or &#x60;spacing&#x60;. |  |
| **see** | **Array&lt;Hash&lt;String, Object&gt;&gt;** | The first doubted ones: &#x60;{ page, caption, why }&#x60;. | [optional] |

## Example

```ruby
require 'chatpanel'

instance = ChatPanel::KbDocumentTables.new(
  read: null,
  doubted: null,
  how: null,
  see: null
)
```

