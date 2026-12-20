# ChatPanel::KbChangesDocumentsInner

## Properties

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **doc** | **String** |  |  |
| **title** | **String** |  |  |
| **work** | **String** |  | [optional] |
| **is** | **String** |  |  |
| **before** | **String** | The version it is compared with. | [optional] |
| **holds** | **Boolean** |  |  |
| **same** | **Integer** | Statements in both. |  |
| **changed** | [**Array&lt;KbStatement&gt;**](KbStatement.md) |  |  |
| **added** | [**Array&lt;KbStatement&gt;**](KbStatement.md) |  |  |
| **removed** | [**Array&lt;KbStatement&gt;**](KbStatement.md) |  |  |
| **more** | **Hash&lt;String, Integer&gt;** |  | [optional] |

## Example

```ruby
require 'chatpanel'

instance = ChatPanel::KbChangesDocumentsInner.new(
  doc: null,
  title: null,
  work: null,
  is: null,
  before: null,
  holds: null,
  same: null,
  changed: null,
  added: null,
  removed: null,
  more: null
)
```

