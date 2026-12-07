# ChatPanel::DictationEditStatus

## Properties

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **state** | **String** | ready, loading, downloading, error or off (not started yet). |  |
| **ok** | **Boolean** |  | [optional] |
| **model** | **String** |  |  |
| **error** | **String** |  | [optional] |
| **available** | **Boolean** | false on the standalone binary, which cannot run the model. | [optional] |
| **approx_mb** | **Float** |  | [optional] |
| **enabled** | **Boolean** |  |  |
| **on_disk** | **Boolean** |  |  |
| **configured** | **Boolean** |  | [optional] |

## Example

```ruby
require 'chatpanel'

instance = ChatPanel::DictationEditStatus.new(
  state: null,
  ok: null,
  model: null,
  error: null,
  available: null,
  approx_mb: null,
  enabled: null,
  on_disk: null,
  configured: null
)
```

