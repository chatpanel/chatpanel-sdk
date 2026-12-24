
# OcrResponse

## Properties
| Name | Type | Description | Notes |
| ------------ | ------------- | ------------- | ------------- |
| **hash** | **kotlin.String** | SHA-256 of the bytes. |  |
| **reader** | **kotlin.String** | Who read. |  |
| **&#x60;where&#x60;** | [**inline**](#&#x60;Where&#x60;) | Where it runs. |  |
| **of** | **kotlin.Int** | How many pages the document has. |  |
| **pages** | [**kotlin.collections.List&lt;OcrPage&gt;**](OcrPage.md) |  |  |
| **ms** | [**java.math.BigDecimal**](java.math.BigDecimal.md) |  |  |


<a id="`Where`"></a>
## Enum: where
| Name | Value |
| ---- | ----- |
| &#x60;where&#x60; | device, trusted, any |



