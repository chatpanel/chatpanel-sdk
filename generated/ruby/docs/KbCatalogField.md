# ChatPanel::KbCatalogField

## Properties

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **id** | **String** | Its own within the group; where groups share it, an extraction calls it &#x60;group/id&#x60;. |  |
| **title** | **String** |  | [optional] |
| **meaning** | **String** |  | [optional] |
| **group** | **String** |  | [optional] |
| **type** | **String** |  | [optional][default to &#39;string&#39;] |
| **unit** | **String** |  | [optional] |
| **values** | [**Array&lt;KbCatalogFieldValuesInner&gt;**](KbCatalogFieldValuesInner.md) | The choices of an &#x60;enum&#x60;: words, or &#x60;{ value, meaning }&#x60;. | [optional] |
| **means** | **Hash&lt;String, String&gt;** | As returned: what each choice stands for. | [optional] |
| **many** | **Boolean** |  | [optional] |
| **min** | **Float** |  | [optional] |
| **max** | **Float** |  | [optional] |
| **core** | **Boolean** | One of the few to read first. | [optional] |
| **terms** | **Array&lt;String&gt;** | The words documents use for it: searched. | [optional] |
| **avoid** | **Array&lt;String&gt;** | What it is mistaken for: told to the model, never searched. | [optional] |
| **headings** | **Array&lt;String&gt;** | The headings documents usually set it out under: told to whoever chooses among titles. | [optional] |
| **guide** | **String** |  | [optional] |
| **same_as** | **String** | The id of the field it repeats. | [optional] |

## Example

```ruby
require 'chatpanel'

instance = ChatPanel::KbCatalogField.new(
  id: null,
  title: null,
  meaning: null,
  group: null,
  type: null,
  unit: null,
  values: null,
  means: null,
  many: null,
  min: null,
  max: null,
  core: null,
  terms: null,
  avoid: null,
  headings: null,
  guide: null,
  same_as: null
)
```

