

# KbCatalogField


## Properties

| Name | Type | Description | Notes |
|------------ | ------------- | ------------- | -------------|
|**id** | **String** | Its own within the group; where groups share it, an extraction calls it &#x60;group/id&#x60;. |  |
|**title** | **String** |  |  [optional] |
|**meaning** | **String** |  |  [optional] |
|**group** | **String** |  |  [optional] |
|**type** | [**TypeEnum**](#TypeEnum) |  |  [optional] |
|**unit** | **String** |  |  [optional] |
|**values** | [**List&lt;KbCatalogFieldValuesInner&gt;**](KbCatalogFieldValuesInner.md) | The choices of an &#x60;enum&#x60;: words, or &#x60;{ value, meaning }&#x60;. |  [optional] |
|**means** | **Map&lt;String, String&gt;** | As returned: what each choice stands for. |  [optional] |
|**many** | **Boolean** |  |  [optional] |
|**min** | **BigDecimal** |  |  [optional] |
|**max** | **BigDecimal** |  |  [optional] |
|**core** | **Boolean** | One of the few to read first. |  [optional] |
|**terms** | **List&lt;String&gt;** | The words documents use for it: searched. |  [optional] |
|**avoid** | **List&lt;String&gt;** | What it is mistaken for: told to the model, never searched. |  [optional] |
|**headings** | **List&lt;String&gt;** | The headings documents usually set it out under: told to whoever chooses among titles. |  [optional] |
|**guide** | **String** |  |  [optional] |
|**sameAs** | **String** | The id of the field it repeats. |  [optional] |



## Enum: TypeEnum

| Name | Value |
|---- | -----|
| STRING | &quot;string&quot; |
| NUMBER | &quot;number&quot; |
| INTEGER | &quot;integer&quot; |
| BOOLEAN | &quot;boolean&quot; |
| ENUM | &quot;enum&quot; |
| DATE | &quot;date&quot; |



