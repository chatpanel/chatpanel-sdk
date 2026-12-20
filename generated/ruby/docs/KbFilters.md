# ChatPanel::KbFilters

## Properties

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **pages** | **Array&lt;Integer&gt;** |  | [optional] |
| **label** | **String** |  | [optional] |
| **section** | **String** |  | [optional] |
| **form** | **String** |  | [optional] |
| **types** | **Array&lt;String&gt;** |  | [optional] |
| **docs** | **Array&lt;String&gt;** |  | [optional] |
| **not_docs** | **Array&lt;String&gt;** | Never these (gateway 0.207.0+). | [optional] |
| **tags** | **Array&lt;String&gt;** | Only documents with one of these tags (gateway 0.207.0+). | [optional] |
| **not_tags** | **Array&lt;String&gt;** | Never documents with one of these tags (gateway 0.207.0+). | [optional] |
| **policy** | **String** | &#x60;off&#x60;: look past the base&#39;s saved policy (gateway 0.207.0+). | [optional][default to &#39;on&#39;] |
| **as_of** | **Date** | Read each document&#39;s version that held on this day (gateway 0.203.0+); without it, the one that holds now. | [optional] |
| **versions** | **String** | &#x60;all&#x60;: every version, the past ones marked &#x60;past&#x60; (gateway 0.203.0+). | [optional][default to &#39;current&#39;] |

## Example

```ruby
require 'chatpanel'

instance = ChatPanel::KbFilters.new(
  pages: null,
  label: null,
  section: null,
  form: null,
  types: null,
  docs: null,
  not_docs: null,
  tags: null,
  not_tags: null,
  policy: null,
  as_of: null,
  versions: null
)
```

