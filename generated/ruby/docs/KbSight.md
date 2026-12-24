# ChatPanel::KbSight

## Properties

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **model** | **String** | &#x60;auto&#x60;, &#x60;off&#x60;, or the id of a model that can look at a page. |  |
| **cloud** | **Boolean** | Allow a model that runs outside this machine and network: the page is sent to it as it is. | [optional][default to false] |

## Example

```ruby
require 'chatpanel'

instance = ChatPanel::KbSight.new(
  model: null,
  cloud: null
)
```

