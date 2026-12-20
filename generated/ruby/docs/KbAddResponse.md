# ChatPanel::KbAddResponse

## Properties

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **added** | [**Array&lt;KbAddResponseAddedInner&gt;**](KbAddResponseAddedInner.md) |  |  |
| **unchanged** | [**Array&lt;KbAddResponseUnchangedInner&gt;**](KbAddResponseUnchangedInner.md) | With &#x60;files&#x60;: those whose document is already here as it is (gateway 0.203.0+). &#x60;back&#x60;: an earlier version published again. | [optional] |
| **skipped** | [**Array&lt;KbAddResponseSkippedInner&gt;**](KbAddResponseSkippedInner.md) |  |  |
| **embedded** | **Integer** | Passages given a vector in this call. | [optional] |
| **kb** | [**KbStatus**](KbStatus.md) |  |  |
| **ms** | **Float** |  | [optional] |

## Example

```ruby
require 'chatpanel'

instance = ChatPanel::KbAddResponse.new(
  added: null,
  unchanged: null,
  skipped: null,
  embedded: null,
  kb: null,
  ms: null
)
```

