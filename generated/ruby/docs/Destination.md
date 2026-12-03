# ChatPanel::Destination

## Properties

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **id** | **String** | Its name (\&quot;Example AI\&quot;, \&quot;claude\&quot;). |  |
| **type** | **String** |  |  |
| **models** | **Array&lt;String&gt;** |  |  |
| **base_url** | **String** | api: the provider&#39;s base URL. | [optional] |
| **protocol** | **String** | api: the API shape it speaks. | [optional] |
| **has_key** | **Boolean** | api: a key is saved. | [optional] |
| **agent** | **String** | agent: the bridge agent that runs it. | [optional] |
| **service** | **String** | Set when an engine the Runtime started serves it. | [optional] |
| **from_endpoint** | **Boolean** | Made from a panel endpoint; deleting that endpoint removes it. | [optional] |
| **endpoint_id** | **String** |  | [optional] |

## Example

```ruby
require 'chatpanel'

instance = ChatPanel::Destination.new(
  id: null,
  type: null,
  models: null,
  base_url: null,
  protocol: null,
  has_key: null,
  agent: null,
  service: null,
  from_endpoint: null,
  endpoint_id: null
)
```

