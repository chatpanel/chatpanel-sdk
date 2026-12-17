# ChatPanel::VideoTranscript

## Properties

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **title** | **String** |  |  |
| **url** | **String** |  | [optional] |
| **path** | **String** |  | [optional] |
| **language** | **String** |  | [optional] |
| **source** | **String** | &#x60;captions&#x60;, or &#x60;speech&#x60;: a speech model&#39;s words, where a name may be misspelt. | [optional] |
| **heard** | **Boolean** | Transcribed from its sound. | [optional] |
| **duration_sec** | **Integer** |  | [optional] |
| **text** | **String** | Markdown: what it is, then &#x60;## Transcript&#x60; with a &#x60;[m:ss]&#x60; moment on each paragraph. |  |
| **chars** | **Integer** |  | [optional] |

## Example

```ruby
require 'chatpanel'

instance = ChatPanel::VideoTranscript.new(
  title: null,
  url: null,
  path: null,
  language: null,
  source: null,
  heard: null,
  duration_sec: null,
  text: null,
  chars: null
)
```

