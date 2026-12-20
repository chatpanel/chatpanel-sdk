# ChatPanel::KbChangesRequestSince

## Class instance methods

### `openapi_one_of`

Returns the list of classes defined in oneOf.

#### Example

```ruby
require 'chatpanel'

ChatPanel::KbChangesRequestSince.openapi_one_of
# =>
# [
#   :'Date',
#   :'Integer'
# ]
```

### build

Find the appropriate object from the `openapi_one_of` list and casts the data into it.

#### Example

```ruby
require 'chatpanel'

ChatPanel::KbChangesRequestSince.build(data)
# => #<Date:0x00007fdd4aab02a0>

ChatPanel::KbChangesRequestSince.build(data_that_doesnt_match)
# => nil
```

#### Parameters

| Name | Type | Description |
| ---- | ---- | ----------- |
| **data** | **Mixed** | data to be matched against the list of oneOf items |

#### Return type

- `Date`
- `Integer`
- `nil` (if no type matches)

