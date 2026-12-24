# ChatPanel::KbExtractResult

## Properties

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **id** | **String** |  |  |
| **title** | **String** |  |  |
| **state** | **String** | &#x60;rule&#x60;: no number is stated, and &#x60;rules&#x60; says how it is set (gateway 0.261.0+). |  |
| **values** | [**Array&lt;KbExtractValue&gt;**](KbExtractValue.md) |  |  |
| **rules** | [**Array&lt;KbExtractValue&gt;**](KbExtractValue.md) | For a number: what the documents state in words in its place, each quoted and cited; &#x60;value&#x60; is those words. | [optional] |
| **rejected** | [**Array&lt;KbExtractValue&gt;**](KbExtractValue.md) |  |  |
| **passages** | [**Array&lt;KbExtractCite&gt;**](KbExtractCite.md) |  |  |
| **error** | **String** |  | [optional] |
| **same_as** | **String** | Answered by this field&#39;s lookup. | [optional] |
| **needs** | [**Array&lt;KbNeed&gt;**](KbNeed.md) |  | [optional] |
| **cases** | [**Array&lt;KbExtractResultCasesInner&gt;**](KbExtractResultCasesInner.md) | With &#x60;cases&#x60; asked: each by its state. &#x60;general&#x60;: no value of its own, and one that is limited to no case. | [optional] |
| **more** | **Boolean** | Its passages or its time ran out while they were still giving values: there may be more than these. | [optional] |
| **trace** | [**KbExtractResultTrace**](KbExtractResultTrace.md) |  |  |

## Example

```ruby
require 'chatpanel'

instance = ChatPanel::KbExtractResult.new(
  id: null,
  title: null,
  state: null,
  values: null,
  rules: null,
  rejected: null,
  passages: null,
  error: null,
  same_as: null,
  needs: null,
  cases: null,
  more: null,
  trace: null
)
```

