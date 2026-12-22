# ChatPanel::SmartSearchRequestAllOfFacets

## Class instance methods

### `openapi_one_of`

Returns the list of classes defined in oneOf.

#### Example

```ruby
require 'chatpanel'

ChatPanel::SmartSearchRequestAllOfFacets.openapi_one_of
# =>
# [
#   :'Boolean',
#   :'FacetConstraints'
# ]
```

### build

Find the appropriate object from the `openapi_one_of` list and casts the data into it.

#### Example

```ruby
require 'chatpanel'

ChatPanel::SmartSearchRequestAllOfFacets.build(data)
# => #<Boolean:0x00007fdd4aab02a0>

ChatPanel::SmartSearchRequestAllOfFacets.build(data_that_doesnt_match)
# => nil
```

#### Parameters

| Name | Type | Description |
| ---- | ---- | ----------- |
| **data** | **Mixed** | data to be matched against the list of oneOf items |

#### Return type

- `Boolean`
- `FacetConstraints`
- `nil` (if no type matches)

