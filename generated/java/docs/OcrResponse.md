

# OcrResponse


## Properties

| Name | Type | Description | Notes |
|------------ | ------------- | ------------- | -------------|
|**hash** | **String** | SHA-256 of the bytes. |  |
|**reader** | **String** | Who read. |  |
|**where** | [**WhereEnum**](#WhereEnum) | Where it runs. |  |
|**of** | **Integer** | How many pages the document has. |  |
|**pages** | [**List&lt;OcrPage&gt;**](OcrPage.md) |  |  |
|**ms** | **BigDecimal** |  |  |



## Enum: WhereEnum

| Name | Value |
|---- | -----|
| DEVICE | &quot;device&quot; |
| TRUSTED | &quot;trusted&quot; |
| ANY | &quot;any&quot; |



