
# BrowserAnnounce

## Properties
| Name | Type | Description | Notes |
| ------------ | ------------- | ------------- | ------------- |
| **session** | **kotlin.String** |  |  |
| **spec** | [**kotlin.collections.Map&lt;kotlin.String, kotlin.Any&gt;**](kotlin.Any.md) |  |  |
| **browser** | [**BrowserInfo**](BrowserInfo.md) |  |  [optional] |
| **extension** | **kotlin.String** |  |  [optional] |
| **system** | **kotlin.String** |  |  [optional] |
| **actions** | **kotlin.collections.List&lt;kotlin.collections.Map&lt;kotlin.String, kotlin.Any&gt;&gt;** | Optional — the full specs behind the dispatcher. |  [optional] |
| **jobs** | **kotlin.Boolean** | The browser also runs an agent task&#39;s browsing in a window of its own (gateway 0.192.0+). Those calls come only from the task host — POST /v1/browser/call refuses job_* actions. |  [optional] |



