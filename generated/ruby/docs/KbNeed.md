# ChatPanel::KbNeed

## Properties

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **ref** | **String** | As a person would say it: &#x60;Ordinance 127376&#x60;. |  |
| **kind** | **String** |  |  |
| **number** | **String** |  |  |
| **key** | **String** |  |  |
| **document** | **Boolean** | A document of its own, not a section. | [optional] |
| **from** | **String** | The passage that sends there. |  |
| **why** | **String** | Its words. |  |
| **fields** | **Array&lt;String&gt;** | In &#x60;report.needs&#x60;: the fields that rest on it. | [optional] |

## Example

```ruby
require 'chatpanel'

instance = ChatPanel::KbNeed.new(
  ref: null,
  kind: null,
  number: null,
  key: null,
  document: null,
  from: null,
  why: null,
  fields: null
)
```

