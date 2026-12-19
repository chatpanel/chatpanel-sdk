

# BrowserAnnounce


## Properties

| Name | Type | Description | Notes |
|------------ | ------------- | ------------- | -------------|
|**session** | **String** |  |  |
|**browser** | [**BrowserInfo**](BrowserInfo.md) |  |  [optional] |
|**extension** | **String** |  |  [optional] |
|**spec** | **Map&lt;String, Object&gt;** |  |  |
|**system** | **String** |  |  [optional] |
|**actions** | **List&lt;Map&lt;String, Object&gt;&gt;** | Optional — the full specs behind the dispatcher. |  [optional] |
|**jobs** | **Boolean** | The browser also runs an agent task&#39;s browsing in a window of its own (gateway 0.192.0+). Those calls come only from the task host — POST /v1/browser/call refuses job_* actions. |  [optional] |



