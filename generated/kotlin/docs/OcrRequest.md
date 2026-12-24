
# OcrRequest

## Properties
| Name | Type | Description | Notes |
| ------------ | ------------- | ------------- | ------------- |
| **&#x60;data&#x60;** | **kotlin.ByteArray** | The PDF or image, base64. At most 64 MB decoded. |  |
| **name** | **kotlin.String** | The file name; the bytes decide what it is. |  [optional] |
| **pages** | **kotlin.collections.List&lt;kotlin.Int&gt;** | Which pages, 1-based. Absent: the first ones. |  [optional] |
| **reader** | **kotlin.String** | &#x60;auto&#x60; (the default), &#x60;system&#x60;, or a reader&#39;s &#x60;id&#x60;. |  [optional] |
| **cloud** | **kotlin.Boolean** | &#x60;true&#x60; allows a reader outside this machine and network to be sent the page. |  [optional] |



