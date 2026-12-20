# ChatPanel::KbPreferGroup

## Class instance methods

### `openapi_one_of`

Returns the list of classes defined in oneOf.

#### Example

```ruby
require 'chatpanel'

ChatPanel::KbPreferGroup.openapi_one_of
# =>
# [
#   :'Array<String>',
#   :'KbPreferGroupOneOf',
#   :'String'
# ]
```

### build

Find the appropriate object from the `openapi_one_of` list and casts the data into it.

#### Example

```ruby
require 'chatpanel'

ChatPanel::KbPreferGroup.build(data)
# => #<Array<String>:0x00007fdd4aab02a0>

ChatPanel::KbPreferGroup.build(data_that_doesnt_match)
# => nil
```

#### Parameters

| Name | Type | Description |
| ---- | ---- | ----------- |
| **data** | **Mixed** | data to be matched against the list of oneOf items |

#### Return type

- `Array<String>`
- `KbPreferGroupOneOf`
- `String`
- `nil` (if no type matches)

