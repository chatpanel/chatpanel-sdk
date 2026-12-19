# BrowserAnnounce

## Properties

Name | Type | Description | Notes
------------ | ------------- | ------------- | -------------
**session** | **String** |  | 
**browser** | Option<[**models::BrowserInfo**](BrowserInfo.md)> |  | [optional]
**extension** | Option<**String**> |  | [optional]
**spec** | **std::collections::HashMap<String, serde_json::Value>** |  | 
**system** | Option<**String**> |  | [optional]
**actions** | Option<**Vec<std::collections::HashMap<String, serde_json::Value>>**> | Optional — the full specs behind the dispatcher. | [optional]
**jobs** | Option<**bool**> | The browser also runs an agent task's browsing in a window of its own (gateway 0.192.0+). Those calls come only from the task host — POST /v1/browser/call refuses job_* actions. | [optional][default to false]

[[Back to Model list]](../README.md#documentation-for-models) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to README]](../README.md)


