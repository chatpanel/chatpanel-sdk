# BrowserAnnounce

## Properties
Name | Type | Description | Notes
------------ | ------------- | ------------- | -------------
**session** | **String** |  | 
**browser** | [**BrowserInfo**](BrowserInfo.md) |  | [optional] 
**_extension** | **String** |  | [optional] 
**spec** | **[String: JSONValue]** |  | 
**system** | **String** |  | [optional] 
**actions** | [[String: JSONValue]] | Optional — the full specs behind the dispatcher. | [optional] 
**jobs** | **Bool** | The browser also runs an agent task&#39;s browsing in a window of its own (gateway 0.192.0+). Those calls come only from the task host — POST /v1/browser/call refuses job_* actions. | [optional] [default to false]

[[Back to Model list]](../README.md#documentation-for-models) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to README]](../README.md)


