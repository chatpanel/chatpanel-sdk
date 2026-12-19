# BrowserAnnounce

## Properties

Name | Type | Description | Notes
------------ | ------------- | ------------- | -------------
**session** | **string** |  |
**browser** | [**\ChatPanelSdk\Model\BrowserInfo**](BrowserInfo.md) |  | [optional]
**extension** | **string** |  | [optional]
**spec** | **array<string,mixed>** |  |
**system** | **string** |  | [optional]
**actions** | **array<string,mixed>[]** | Optional — the full specs behind the dispatcher. | [optional]
**jobs** | **bool** | The browser also runs an agent task&#39;s browsing in a window of its own (gateway 0.192.0+). Those calls come only from the task host — POST /v1/browser/call refuses job_* actions. | [optional] [default to false]

[[Back to Model list]](../../README.md#models) [[Back to API list]](../../README.md#endpoints) [[Back to README]](../../README.md)
