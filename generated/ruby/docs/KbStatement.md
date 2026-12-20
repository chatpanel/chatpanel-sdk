# ChatPanel::KbStatement

## Properties

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **text** | **String** |  | [optional] |
| **before** | **String** |  | [optional] |
| **after** | **String** |  | [optional] |
| **page** | **Integer** |  | [optional] |
| **page_before** | **Integer** |  | [optional] |
| **section** | **String** |  | [optional] |
| **chunk** | **String** |  | [optional] |
| **numbers** | [**KbStatementNumbers**](KbStatementNumbers.md) |  | [optional] |

## Example

```ruby
require 'chatpanel'

instance = ChatPanel::KbStatement.new(
  text: null,
  before: null,
  after: null,
  page: null,
  page_before: null,
  section: null,
  chunk: null,
  numbers: null
)
```

