# ChatPanel::RecordGuide

## Properties

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **scope** | [**RecordGuideScope**](RecordGuideScope.md) |  | [optional] |
| **facets** | [**Array&lt;RecordGuideFacetsInner&gt;**](RecordGuideFacetsInner.md) |  | [optional] |
| **decided** | **Array&lt;Hash&lt;String, Object&gt;&gt;** |  | [optional] |
| **owed** | **Array&lt;Hash&lt;String, Object&gt;&gt;** |  | [optional] |
| **disputed** | **Array&lt;Hash&lt;String, Object&gt;&gt;** |  | [optional] |
| **open** | **Array&lt;Hash&lt;String, Object&gt;&gt;** |  | [optional] |
| **drove** | **Array&lt;Hash&lt;String, Object&gt;&gt;** |  | [optional] |
| **exchanges** | **Array&lt;Hash&lt;String, Object&gt;&gt;** |  | [optional] |
| **drew** | **Array&lt;Hash&lt;String, Object&gt;&gt;** |  | [optional] |
| **note** | **String** |  | [optional] |

## Example

```ruby
require 'chatpanel'

instance = ChatPanel::RecordGuide.new(
  scope: null,
  facets: null,
  decided: null,
  owed: null,
  disputed: null,
  open: null,
  drove: null,
  exchanges: null,
  drew: null,
  note: null
)
```

