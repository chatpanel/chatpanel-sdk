# ChatPanel::KeptAudio

## Properties

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **count** | **Integer** | Sessions kept. |  |
| **bytes** | **Integer** | Their size on disk. |  |
| **folder** | **String** | Where they are, on this computer. |  |
| **open** | **Integer** | Kept sessions still being recorded. |  |
| **forgets** | **Boolean** | This gateway can delete one meeting&#39;s audio (0.238.0+). | [optional] |
| **sessions** | [**Array&lt;KeptAudioSessionsInner&gt;**](KeptAudioSessionsInner.md) | Newest first (at most 200). |  |

## Example

```ruby
require 'chatpanel'

instance = ChatPanel::KeptAudio.new(
  count: null,
  bytes: null,
  folder: null,
  open: null,
  forgets: null,
  sessions: null
)
```

