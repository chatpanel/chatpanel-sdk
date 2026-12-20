# ChatPanel::KbAddFile

## Properties

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **path** | **String** |  |  |
| **title** | **String** |  | [optional] |
| **url** | **String** | The http(s) address it came from, kept with the document. Added again from the same address, unchanged content adds nothing and changed content is the next version of it (gateway 0.203.0+). | [optional] |
| **pages** | **String** | Read only these pages of it — &#x60;1-386&#x60;, &#x60;2, 10-14&#x60;; they keep their numbers. For a file that reprints another document, or one no longer in force (gateway 0.205.0+). | [optional] |
| **work** | **String** | What it is a version of, when its address does not say: editions published at addresses of their own. | [optional] |
| **valid_from** | **Date** | The day it took effect. Without one, the day it was first added stands in. | [optional] |
| **valid_to** | **Date** | The first day it no longer holds. | [optional] |
| **tags** | **Array&lt;String&gt;** | The caller&#39;s own words for what it is — what &#x60;filters.tags&#x60;, a policy and &#x60;prefer&#x60; go by (gateway 0.207.0+). | [optional] |
| **proposed** | **Boolean** | Published, not adopted: it holds on no day (gateway 0.207.0+). | [optional] |
| **basis** | **String** | What its dates rest on (gateway 0.207.0+). | [optional] |

## Example

```ruby
require 'chatpanel'

instance = ChatPanel::KbAddFile.new(
  path: null,
  title: null,
  url: null,
  pages: null,
  work: null,
  valid_from: null,
  valid_to: null,
  tags: null,
  proposed: null,
  basis: null
)
```

