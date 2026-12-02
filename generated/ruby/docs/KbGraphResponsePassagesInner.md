# ChatPanel::KbGraphResponsePassagesInner

## Properties

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **id** | **String** |  | [optional] |
| **why** | **String** |  | [optional] |
| **title** | **String** |  | [optional] |
| **page** | **Integer** |  | [optional] |
| **label** | **String** | The printed page label. | [optional] |
| **section** | **String** |  | [optional] |
| **cite** | **String** |  | [optional] |
| **text** | **String** | The passage&#39;s first characters; read the whole one by id. | [optional] |
| **relevance** | **Float** | How much of the question it answers (with &#x60;query&#x60;). | [optional] |

## Example

```ruby
require 'chatpanel'

instance = ChatPanel::KbGraphResponsePassagesInner.new(
  id: null,
  why: null,
  title: null,
  page: null,
  label: null,
  section: null,
  cite: null,
  text: null,
  relevance: null
)
```

