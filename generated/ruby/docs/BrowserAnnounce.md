# ChatPanel::BrowserAnnounce

## Properties

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **session** | **String** |  |  |
| **browser** | [**BrowserInfo**](BrowserInfo.md) |  | [optional] |
| **extension** | **String** |  | [optional] |
| **spec** | **Hash&lt;String, Object&gt;** |  |  |
| **system** | **String** |  | [optional] |
| **actions** | **Array&lt;Hash&lt;String, Object&gt;&gt;** | Optional — the full specs behind the dispatcher. | [optional] |
| **jobs** | **Boolean** | The browser also runs an agent task&#39;s browsing in a window of its own (gateway 0.192.0+). Those calls come only from the task host — POST /v1/browser/call refuses job_* actions. | [optional][default to false] |

## Example

```ruby
require 'chatpanel'

instance = ChatPanel::BrowserAnnounce.new(
  session: null,
  browser: null,
  extension: null,
  spec: null,
  system: null,
  actions: null,
  jobs: null
)
```

