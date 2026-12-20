# ChatPanel::KbExtractRequestCasesInner

## Class instance methods

### `openapi_one_of`

Returns the list of classes defined in oneOf.

#### Example

```ruby
require 'chatpanel'

ChatPanel::KbExtractRequestCasesInner.openapi_one_of
# =>
# [
#   :'KbExtractCase',
#   :'String'
# ]
```

### build

Find the appropriate object from the `openapi_one_of` list and casts the data into it.

#### Example

```ruby
require 'chatpanel'

ChatPanel::KbExtractRequestCasesInner.build(data)
# => #<KbExtractCase:0x00007fdd4aab02a0>

ChatPanel::KbExtractRequestCasesInner.build(data_that_doesnt_match)
# => nil
```

#### Parameters

| Name | Type | Description |
| ---- | ---- | ----------- |
| **data** | **Mixed** | data to be matched against the list of oneOf items |

#### Return type

- `KbExtractCase`
- `String`
- `nil` (if no type matches)

