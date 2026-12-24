
# KbExtractField

## Properties
| Name | Type | Description | Notes |
| ------------ | ------------- | ------------- | ------------- |
| **id** | **kotlin.String** |  |  |
| **title** | **kotlin.String** | What the field is called; the id&#39;s words when absent. |  [optional] |
| **description** | **kotlin.String** | What it means — searched, and told to the model. |  [optional] |
| **section** | **kotlin.String** |  |  [optional] |
| **type** | [**inline**](#Type) |  |  [optional] |
| **propertyValues** | **kotlin.collections.List&lt;kotlin.String&gt;** | The choices of an &#x60;enum&#x60;. |  [optional] |
| **many** | **kotlin.Boolean** | The field may hold several values; otherwise two for one case are a conflict. |  [optional] |
| **min** | [**java.math.BigDecimal**](java.math.BigDecimal.md) |  |  [optional] |
| **max** | [**java.math.BigDecimal**](java.math.BigDecimal.md) |  |  [optional] |
| **unit** | **kotlin.String** |  |  [optional] |
| **terms** | **kotlin.collections.List&lt;kotlin.String&gt;** | Other words documents use for it: the first 15 are searched. |  [optional] |
| **avoid** | **kotlin.collections.List&lt;kotlin.String&gt;** | What it is mistaken for: told to the model, never searched. |  [optional] |
| **headings** | **kotlin.collections.List&lt;kotlin.String&gt;** | The headings documents usually set it out under: told to whoever chooses among titles. |  [optional] |
| **guide** | **kotlin.String** | How to read it, in plain words: told to the model. |  [optional] |
| **sameAs** | **kotlin.String** | The id of the field it repeats: looked up once, answered for both (gateway 0.201.0+). |  [optional] |


<a id="Type"></a>
## Enum: type
| Name | Value |
| ---- | ----- |
| type | string, number, integer, boolean, enum, date |



