# ChatPanel::KbGraphResponse

## Properties

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **node** | [**KbGraphResponseNode**](KbGraphResponseNode.md) |  |  |
| **neighbours** | [**Array&lt;KbGraphResponseNeighboursInner&gt;**](KbGraphResponseNeighboursInner.md) |  |  |
| **to** | **String** |  | [optional] |
| **path** | [**Array&lt;KbGraphResponsePathInner&gt;**](KbGraphResponsePathInner.md) |  | [optional] |
| **passages** | [**Array&lt;KbGraphResponsePassagesInner&gt;**](KbGraphResponsePassagesInner.md) | Since 0.149.0 — the passages one step reaches, each with why: &#x60;defines it&#x60;, &#x60;uses it&#x60;, &#x60;mentions it&#x60;, &#x60;the section on it&#x60;, &#x60;in this section&#x60;, &#x60;refers to it&#x60;, &#x60;it refers to &lt;Table 3&gt;&#x60;, &#x60;this passage&#x60;. | [optional] |
| **_next** | [**Array&lt;KbGraphResponseNextInner&gt;**](KbGraphResponseNextInner.md) | Since 0.149.0 — the names to step to next, toward the question when one was sent. | [optional] |
| **message** | **String** |  | [optional] |

## Example

```ruby
require 'chatpanel'

instance = ChatPanel::KbGraphResponse.new(
  node: null,
  neighbours: null,
  to: null,
  path: null,
  passages: null,
  _next: null,
  message: null
)
```

