# ChatPanel::ErrorResponseErrorOneOf

## Properties

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **message** | **String** |  |  |
| **type** | **String** | A stable machine word — &#x60;not_found&#x60;, &#x60;invalid_request&#x60;, &#x60;unavailable&#x60;, &#x60;auth&#x60;, &#x60;policy&#x60;, &#x60;sources_mine_only&#x60;, … | [optional] |
| **code** | **String** | A finer word when there is one — &#x60;agent_lane_token_required&#x60;, &#x60;org_policy&#x60;, &#x60;name_detection_failed&#x60;, &#x60;sources-mine-only&#x60;. | [optional] |
| **reason** | **String** | With &#x60;name_detection_failed&#x60;: why — &#x60;error&#x60;, &#x60;timeout&#x60;, &#x60;starting&#x60;, &#x60;not-running&#x60;. | [optional] |

## Example

```ruby
require 'chatpanel'

instance = ChatPanel::ErrorResponseErrorOneOf.new(
  message: null,
  type: null,
  code: null,
  reason: null
)
```

