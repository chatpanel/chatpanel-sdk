# OcrRequest

## Properties

Name | Type | Description | Notes
------------ | ------------- | ------------- | -------------
**name** | **string** | The file name; the bytes decide what it is. | [optional]
**data** | **string** | The PDF or image, base64. At most 64 MB decoded. |
**pages** | **int[]** | Which pages, 1-based. Absent: the first ones. | [optional]
**reader** | **string** | &#x60;auto&#x60; (the default), &#x60;system&#x60;, or a reader&#39;s &#x60;id&#x60;. | [optional]
**cloud** | **bool** | &#x60;true&#x60; allows a reader outside this machine and network to be sent the page. | [optional]

[[Back to Model list]](../../README.md#models) [[Back to API list]](../../README.md#endpoints) [[Back to README]](../../README.md)
