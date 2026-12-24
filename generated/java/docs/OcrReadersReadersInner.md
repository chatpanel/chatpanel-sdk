

# OcrReadersReadersInner


## Properties

| Name | Type | Description | Notes |
|------------ | ------------- | ------------- | -------------|
|**id** | **String** | What &#x60;reader&#x60; takes. |  |
|**label** | **String** |  |  [optional] |
|**where** | [**WhereEnum**](#WhereEnum) |  |  |
|**kind** | **String** | &#x60;ocr&#x60; (a model made to read pages), &#x60;system&#x60; or &#x60;model&#x60; (a chat model that sees). More may come. |  |



## Enum: WhereEnum

| Name | Value |
|---- | -----|
| DEVICE | &quot;device&quot; |
| TRUSTED | &quot;trusted&quot; |
| ANY | &quot;any&quot; |



