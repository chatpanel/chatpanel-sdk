# ChatPanel::KbMark

## Properties

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **docs** | **Array&lt;String&gt;** |  | [optional] |
| **urls** | **Array&lt;String&gt;** | Every version of what is published there. | [optional] |
| **with_tag** | **String** |  | [optional] |
| **tags** | **Array&lt;String&gt;** |  | [optional] |
| **add_tags** | **Array&lt;String&gt;** |  | [optional] |
| **remove_tags** | **Array&lt;String&gt;** |  | [optional] |
| **valid_from** | **Date** |  | [optional] |
| **valid_to** | **Date** |  | [optional] |
| **basis** | **String** | What the dates rest on. | [optional] |
| **proposed** | **Boolean** | Published, not adopted: it holds on no day. | [optional] |
| **excluded** | **Boolean** | Kept, and never read. | [optional] |
| **official** | **String** | Where the document is published: an http(s) address shown beside its citations, opened at the cited page when it is the PDF. A temporary signed download link is refused. | [optional] |
| **why** | **String** | Why it is excluded. | [optional] |
| **guides** | [**Array&lt;KbGuideMark&gt;**](KbGuideMark.md) | Pages that say where the rest is, beyond those found; or one found that is none (&#x60;off&#x60;). Replaces what was said before. | [optional] |

## Example

```ruby
require 'chatpanel'

instance = ChatPanel::KbMark.new(
  docs: null,
  urls: null,
  with_tag: null,
  tags: null,
  add_tags: null,
  remove_tags: null,
  valid_from: null,
  valid_to: null,
  basis: null,
  proposed: null,
  excluded: null,
  official: null,
  why: null,
  guides: null
)
```

