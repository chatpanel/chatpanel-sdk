# ChatPanel::KbExtractField

## Properties

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **id** | **String** |  |  |
| **title** | **String** | What the field is called; the id&#39;s words when absent. | [optional] |
| **description** | **String** | What it means — searched, and told to the model. | [optional] |
| **section** | **String** |  | [optional] |
| **type** | **String** |  | [optional][default to &#39;string&#39;] |
| **values** | **Array&lt;String&gt;** | The choices of an &#x60;enum&#x60;. | [optional] |
| **many** | **Boolean** | The field may hold several values; otherwise two for one case are a conflict. | [optional][default to false] |
| **min** | **Float** |  | [optional] |
| **max** | **Float** |  | [optional] |
| **unit** | **String** |  | [optional] |
| **terms** | **Array&lt;String&gt;** | Other words documents use for it. | [optional] |
| **same_as** | **String** | The id of the field it repeats: looked up once, answered for both (gateway 0.201.0+). | [optional] |

## Example

```ruby
require 'chatpanel'

instance = ChatPanel::KbExtractField.new(
  id: null,
  title: null,
  description: null,
  section: null,
  type: null,
  values: null,
  many: null,
  min: null,
  max: null,
  unit: null,
  terms: null,
  same_as: null
)
```

