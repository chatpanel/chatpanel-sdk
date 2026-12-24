# OcrRequest

## Properties
Name | Type | Description | Notes
------------ | ------------- | ------------- | -------------
**name** | **String** | The file name; the bytes decide what it is. | [optional] 
**data** | **Data** | The PDF or image, base64. At most 64 MB decoded. | 
**pages** | **[Int]** | Which pages, 1-based. Absent: the first ones. | [optional] 
**reader** | **String** | &#x60;auto&#x60; (the default), &#x60;system&#x60;, or a reader&#39;s &#x60;id&#x60;. | [optional] 
**cloud** | **Bool** | &#x60;true&#x60; allows a reader outside this machine and network to be sent the page. | [optional] 

[[Back to Model list]](../README.md#documentation-for-models) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to README]](../README.md)


