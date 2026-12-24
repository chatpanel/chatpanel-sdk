
# KbCatalogField

## Properties
| Name | Type | Description | Notes |
| ------------ | ------------- | ------------- | ------------- |
| **id** | **kotlin.String** | Its own within the group; where groups share it, an extraction calls it &#x60;group/id&#x60;. |  |
| **title** | **kotlin.String** |  |  [optional] |
| **meaning** | **kotlin.String** |  |  [optional] |
| **group** | **kotlin.String** |  |  [optional] |
| **type** | [**inline**](#Type) |  |  [optional] |
| **unit** | **kotlin.String** |  |  [optional] |
| **propertyValues** | [**kotlin.collections.List&lt;KbCatalogFieldValuesInner&gt;**](KbCatalogFieldValuesInner.md) | The choices of an &#x60;enum&#x60;: words, or &#x60;{ value, meaning }&#x60;. |  [optional] |
| **means** | **kotlin.collections.Map&lt;kotlin.String, kotlin.String&gt;** | As returned: what each choice stands for. |  [optional] |
| **many** | **kotlin.Boolean** |  |  [optional] |
| **min** | [**java.math.BigDecimal**](java.math.BigDecimal.md) |  |  [optional] |
| **max** | [**java.math.BigDecimal**](java.math.BigDecimal.md) |  |  [optional] |
| **core** | **kotlin.Boolean** | One of the few to read first. |  [optional] |
| **terms** | **kotlin.collections.List&lt;kotlin.String&gt;** | The words documents use for it: searched. |  [optional] |
| **avoid** | **kotlin.collections.List&lt;kotlin.String&gt;** | What it is mistaken for: told to the model, never searched. |  [optional] |
| **headings** | **kotlin.collections.List&lt;kotlin.String&gt;** | The headings documents usually set it out under: told to whoever chooses among titles. |  [optional] |
| **guide** | **kotlin.String** |  |  [optional] |
| **sameAs** | **kotlin.String** | The id of the field it repeats. |  [optional] |


<a id="Type"></a>
## Enum: type
| Name | Value |
| ---- | ----- |
| type | string, number, integer, boolean, enum, date |



