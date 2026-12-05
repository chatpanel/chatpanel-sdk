# ChatPanel::Context

## Properties

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **id** | **String** |  |  |
| **title** | **String** |  |  |
| **color** | **String** |  |  |
| **about** | **String** |  |  |
| **keywords** | **Array&lt;String&gt;** |  |  |
| **counts** | [**ContextCounts**](ContextCounts.md) |  | [optional] |
| **last** | **Integer** | The newest item&#39;s time (ms). | [optional] |
| **updated_at** | **Integer** |  |  |
| **instructions** | **String** | How Chap answers inside it (v2, 0.156.0) — empty for a caller without read. | [optional] |
| **refs** | [**Array&lt;ContextRef&gt;**](ContextRef.md) | What it points at, by reference (v2). A ref the caller cannot open in its own system is &#x60;locked&#x60; (name only) or absent (hidden), as the context&#39;s creator chose. | [optional] |
| **mcp_servers** | **Array&lt;String&gt;** | The MCP servers a turn inside it may find; null &#x3D; every one (v2). | [optional] |
| **skills** | **Array&lt;String&gt;** | The skills a turn inside it may find; null &#x3D; every one (v2). | [optional] |
| **access** | [**ContextAccess**](ContextAccess.md) |  | [optional] |

## Example

```ruby
require 'chatpanel'

instance = ChatPanel::Context.new(
  id: null,
  title: null,
  color: null,
  about: null,
  keywords: null,
  counts: null,
  last: null,
  updated_at: null,
  instructions: null,
  refs: null,
  mcp_servers: null,
  skills: null,
  access: null
)
```

