# ChatPanel::KbCard

## Properties

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **id** | **String** |  |  |
| **name** | **String** |  |  |
| **kind** | **String** | &#x60;team&#x60;: copied from a bucket by revision; &#x60;remote&#x60;: held on another gateway. |  |
| **gateway** | **String** | The gateway that holds a remote base. | [optional] |
| **docs** | **Integer** |  | [optional] |
| **pages** | **Integer** |  | [optional] |
| **chunks** | **Integer** |  | [optional] |
| **vectors** | **Integer** |  | [optional] |
| **entities** | **Integer** |  | [optional] |
| **notes** | **Integer** |  | [optional] |
| **coverage** | **Integer** | Percent of passages meaning search reaches. | [optional] |
| **types** | [**Array&lt;KbCardTypesInner&gt;**](KbCardTypesInner.md) |  | [optional] |
| **records** | [**KbRecordCounts**](KbRecordCounts.md) |  | [optional] |
| **strip** | [**Array&lt;KbCardStripInner&gt;**](KbCardStripInner.md) |  | [optional] |
| **health** | [**Array&lt;KbCardHealthInner&gt;**](KbCardHealthInner.md) |  | [optional] |
| **pill** | [**KbCardPill**](KbCardPill.md) |  | [optional] |
| **updated_at** | **Integer** |  | [optional] |
| **synced_at** | **Integer** |  | [optional] |
| **team** | [**KbCardTeam**](KbCardTeam.md) |  | [optional] |
| **reveal** | **Boolean** | Whether this computer has a file to show. | [optional] |

## Example

```ruby
require 'chatpanel'

instance = ChatPanel::KbCard.new(
  id: null,
  name: null,
  kind: null,
  gateway: null,
  docs: null,
  pages: null,
  chunks: null,
  vectors: null,
  entities: null,
  notes: null,
  coverage: null,
  types: null,
  records: null,
  strip: null,
  health: null,
  pill: null,
  updated_at: null,
  synced_at: null,
  team: null,
  reveal: null
)
```

