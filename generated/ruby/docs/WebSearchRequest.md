# ChatPanel::WebSearchRequest

## Properties

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **q** | **String** |  |  |
| **limit** | **Integer** |  | [optional][default to 8] |
| **lang** | **String** | en or en-US; honoured by SearXNG. | [optional] |
| **site** | **String** | A hostname — the site: operator. | [optional] |
| **freshness** | **String** | Honoured by SearXNG (time_range); week maps to month. | [optional] |
| **read** | **Integer** | Read the top N results in this request. | [optional][default to 0] |
| **provider** | **String** | One of the providers &#x60;GET /v1/capabilities&#x60; lists for &#x60;search&#x60;; 404 otherwise. | [optional] |
| **budget_ms** | **Float** |  | [optional] |
| **fanout** | **String** | Ask several engines at once for this search: &#x60;auto&#x60; (when it pays — a question about today, a slow engine, a weak answer), &#x60;always&#x60;, &#x60;never&#x60;. Default: the person&#39;s setting (Auto). Since gateway 0.233.0. | [optional] |
| **deep** | **Boolean** | Research the question: asked a few ways, the top pages read in full, one link followed from an index page, a second round when the pages do not answer. &#x60;read&#x60; is ignored and &#x60;budgetMs&#x60; is the whole pass&#39;s budget (45 000 ms when absent). Since gateway 0.245.0; an older gateway ignores it. | [optional] |

## Example

```ruby
require 'chatpanel'

instance = ChatPanel::WebSearchRequest.new(
  q: null,
  limit: null,
  lang: null,
  site: null,
  freshness: null,
  read: null,
  provider: null,
  budget_ms: null,
  fanout: null,
  deep: null
)
```

