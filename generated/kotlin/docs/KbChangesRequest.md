
# KbChangesRequest

## Properties
| Name | Type | Description | Notes |
| ------------ | ------------- | ------------- | ------------- |
| **since** | [**KbChangesRequestSince**](KbChangesRequestSince.md) |  |  [optional] |
| **docs** | **kotlin.collections.List&lt;kotlin.String&gt;** | Only these documents, whenever they were added. |  [optional] |
| **limit** | **kotlin.Int** | Statements listed per document and kind; &#x60;more&#x60; counts the rest. |  [optional] |
| **schema** | [**kotlin.collections.Map&lt;kotlin.String, kotlin.Any&gt;**](kotlin.Any.md) | The schema as it is now. |  [optional] |
| **fields** | [**kotlin.collections.List&lt;KbExtractField&gt;**](KbExtractField.md) |  |  [optional] |
| **before** | [**KbRun**](KbRun.md) |  |  [optional] |
| **answers** | [**kotlin.collections.List&lt;KbExtractResult&gt;**](KbExtractResult.md) | A new run, to compare with &#x60;before.answers&#x60;. |  [optional] |



