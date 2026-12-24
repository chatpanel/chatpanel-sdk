

# KbExtractField


## Properties

| Name | Type | Description | Notes |
|------------ | ------------- | ------------- | -------------|
|**id** | **String** |  |  |
|**title** | **String** | What the field is called; the id&#39;s words when absent. |  [optional] |
|**description** | **String** | What it means — searched, and told to the model. |  [optional] |
|**section** | **String** |  |  [optional] |
|**type** | [**TypeEnum**](#TypeEnum) |  |  [optional] |
|**values** | **List&lt;String&gt;** | The choices of an &#x60;enum&#x60;. |  [optional] |
|**many** | **Boolean** | The field may hold several values; otherwise two for one case are a conflict. |  [optional] |
|**min** | **BigDecimal** |  |  [optional] |
|**max** | **BigDecimal** |  |  [optional] |
|**unit** | **String** |  |  [optional] |
|**terms** | **List&lt;String&gt;** | Other words documents use for it: the first 15 are searched. |  [optional] |
|**avoid** | **List&lt;String&gt;** | What it is mistaken for: told to the model, never searched. |  [optional] |
|**headings** | **List&lt;String&gt;** | The headings documents usually set it out under: told to whoever chooses among titles. |  [optional] |
|**guide** | **String** | How to read it, in plain words: told to the model. |  [optional] |
|**sameAs** | **String** | The id of the field it repeats: looked up once, answered for both (gateway 0.201.0+). |  [optional] |



## Enum: TypeEnum

| Name | Value |
|---- | -----|
| STRING | &quot;string&quot; |
| NUMBER | &quot;number&quot; |
| INTEGER | &quot;integer&quot; |
| BOOLEAN | &quot;boolean&quot; |
| ENUM | &quot;enum&quot; |
| DATE | &quot;date&quot; |



