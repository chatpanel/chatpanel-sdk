# ChatPanel::KbExtractCite

## Properties

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **passage** | **String** |  |  |
| **kb** | **String** |  | [optional] |
| **doc** | **String** |  |  |
| **title** | **String** |  | [optional] |
| **page** | **Integer** |  |  |
| **label** | **String** | The number printed on the page. | [optional] |
| **section** | **String** |  | [optional] |
| **cite** | **String** |  | [optional] |
| **url** | **String** |  | [optional] |
| **k** | **String** |  | [optional] |
| **past** | **Boolean** | From a version that does not hold on the day asked about. | [optional] |
| **form** | **String** | &#x60;picture&#x60;: read from a picture by a model. | [optional] |
| **table** | [**KbCellCite**](KbCellCite.md) |  | [optional] |
| **cover** | **Float** | On a field&#39;s &#x60;passages&#x60;: the share of the field&#39;s own words it carries. | [optional] |

## Example

```ruby
require 'chatpanel'

instance = ChatPanel::KbExtractCite.new(
  passage: null,
  kb: null,
  doc: null,
  title: null,
  page: null,
  label: null,
  section: null,
  cite: null,
  url: null,
  k: null,
  past: null,
  form: null,
  table: null,
  cover: null
)
```

