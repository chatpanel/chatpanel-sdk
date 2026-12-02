# ChatPanel::KbCardTeam

## Properties

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **revision** | **Integer** |  | [optional] |
| **built_at** | **Integer** |  | [optional] |
| **built_by** | **String** |  | [optional] |
| **where** | **Hash&lt;String, Object&gt;** | The store, its region, the bucket and prefix — never a key. | [optional] |
| **freshness** | [**KbCardTeamFreshness**](KbCardTeamFreshness.md) |  | [optional] |

## Example

```ruby
require 'chatpanel'

instance = ChatPanel::KbCardTeam.new(
  revision: null,
  built_at: null,
  built_by: null,
  where: null,
  freshness: null
)
```

