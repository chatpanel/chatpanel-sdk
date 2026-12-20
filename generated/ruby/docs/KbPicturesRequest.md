# ChatPanel::KbPicturesRequest

## Properties

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **model** | **String** | A model that can look at a picture (from &#x60;GET /v1/models&#x60;). |  |
| **docs** | **Array&lt;String&gt;** | Only these documents. | [optional] |
| **limit** | **Integer** | At most this many pictures in this call. | [optional] |
| **parallel** | **Integer** |  | [optional][default to 1] |
| **again** | **Boolean** | Look at every picture afresh. | [optional][default to false] |
| **cloud** | **Boolean** | The pictures may leave this machine. | [optional][default to false] |

## Example

```ruby
require 'chatpanel'

instance = ChatPanel::KbPicturesRequest.new(
  model: null,
  docs: null,
  limit: null,
  parallel: null,
  again: null,
  cloud: null
)
```

