# ChatPanel::SearchStatusEnginesInner

## Properties

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **id** | **String** | &#x60;searxng&#x60;, a results page (&#x60;bing&#x60;, &#x60;duckduckgo&#x60;…) or &#x60;api:&lt;id&gt;&#x60;. |  |
| **name** | **String** |  |  |
| **kind** | **String** |  |  |
| **enabled** | **Boolean** |  |  |
| **pinned** | **Boolean** | The person put it here; otherwise its place is Auto (its score). |  |
| **score** | **Float** |  | [optional] |
| **success** | **Float** |  | [optional] |
| **searches** | **Integer** |  | [optional] |
| **ms** | **Float** |  | [optional] |
| **last_failure** | **String** |  | [optional] |
| **last_failure_at** | **Integer** |  | [optional] |
| **windows** | [**Hash&lt;String, SearchStatusEnginesInnerWindowsValue&gt;**](SearchStatusEnginesInnerWindowsValue.md) |  | [optional] |
| **allowance** | [**SearchStatusEnginesInnerAllowance**](SearchStatusEnginesInnerAllowance.md) |  | [optional] |
| **resting_until** | **Integer** |  | [optional] |
| **reason** | **String** |  | [optional] |

## Example

```ruby
require 'chatpanel'

instance = ChatPanel::SearchStatusEnginesInner.new(
  id: null,
  name: null,
  kind: null,
  enabled: null,
  pinned: null,
  score: null,
  success: null,
  searches: null,
  ms: null,
  last_failure: null,
  last_failure_at: null,
  windows: null,
  allowance: null,
  resting_until: null,
  reason: null
)
```

