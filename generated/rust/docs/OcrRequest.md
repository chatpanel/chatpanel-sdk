# OcrRequest

## Properties

Name | Type | Description | Notes
------------ | ------------- | ------------- | -------------
**name** | Option<**String**> | The file name; the bytes decide what it is. | [optional]
**data** | **String** | The PDF or image, base64. At most 64 MB decoded. | 
**pages** | Option<**Vec<i32>**> | Which pages, 1-based. Absent: the first ones. | [optional]
**reader** | Option<**String**> | `auto` (the default), `system`, or a reader's `id`. | [optional]
**cloud** | Option<**bool**> | `true` allows a reader outside this machine and network to be sent the page. | [optional]

[[Back to Model list]](../README.md#documentation-for-models) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to README]](../README.md)


