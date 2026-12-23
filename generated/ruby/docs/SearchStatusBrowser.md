# ChatPanel::SearchStatusBrowser

## Properties

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **setting** | **String** | What the person chose: &#x60;own&#x60; (the default) · &#x60;separate&#x60; · &#x60;off&#x60;. | [optional] |
| **lane** | **String** | What reads them now: &#x60;own&#x60; (their browser, in the background) · &#x60;separate&#x60; (the gateway&#39;s own profile) · &#x60;http&#x60; (no browser). | [optional] |
| **says** | **String** | The same in a sentence, for a person. | [optional] |
| **own** | [**SearchStatusBrowserOwn**](SearchStatusBrowserOwn.md) |  | [optional] |
| **separate** | [**SearchStatusBrowserSeparate**](SearchStatusBrowserSeparate.md) |  | [optional] |

## Example

```ruby
require 'chatpanel'

instance = ChatPanel::SearchStatusBrowser.new(
  setting: null,
  lane: null,
  says: null,
  own: null,
  separate: null
)
```

