# ChatPanel::KbChangesRequest

## Properties

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **since** | [**KbChangesRequestSince**](KbChangesRequestSince.md) |  | [optional] |
| **docs** | **Array&lt;String&gt;** | Only these documents, whenever they were added. | [optional] |
| **limit** | **Integer** | Statements listed per document and kind; &#x60;more&#x60; counts the rest. | [optional][default to 50] |
| **schema** | **Hash&lt;String, Object&gt;** | The schema as it is now. | [optional] |
| **fields** | [**Array&lt;KbExtractField&gt;**](KbExtractField.md) |  | [optional] |
| **before** | [**KbRun**](KbRun.md) |  | [optional] |
| **answers** | [**Array&lt;KbExtractResult&gt;**](KbExtractResult.md) | A new run, to compare with &#x60;before.answers&#x60;. | [optional] |

## Example

```ruby
require 'chatpanel'

instance = ChatPanel::KbChangesRequest.new(
  since: null,
  docs: null,
  limit: null,
  schema: null,
  fields: null,
  before: null,
  answers: null
)
```

