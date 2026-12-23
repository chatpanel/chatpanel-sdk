# ChatPanel::WebSearchResult

## Properties

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **rank** | **Integer** |  |  |
| **url** | **String** |  |  |
| **title** | **String** |  |  |
| **snippet** | **String** |  |  |
| **engine** | **String** | The engine that produced it (SearXNG: the first of &#x60;engines&#x60;; serp: the engine asked — &#x60;duckduckgo&#x60;, &#x60;startpage&#x60;, &#x60;bing&#x60;, or &#x60;api:&lt;id&gt;&#x60; for a search API such as &#x60;api:exa&#x60;). Since gateway 0.79.0 every result carries it; the provider id when nothing finer is known. | [optional] |
| **via** | **String** | The kind of door it came through: &#x60;gateway&#x60; · &#x60;searxng&#x60; · &#x60;api&#x60; (a search API) · &#x60;page&#x60; (a results page read) · &#x60;browser&#x60; (the person&#39;s own browser). A client meeting a value it does not know shows it as it is. Since gateway 0.79.0. | [optional] |
| **engines** | **Array&lt;String&gt;** | Every engine that returned it — SearXNG&#39;s own, or (since gateway 0.233.0) the engines a fan-out asked. | [optional] |
| **score** | **Float** | SearXNG&#39;s fused score. | [optional] |
| **published_date** | **String** |  | [optional] |
| **read** | [**ReadResponse**](ReadResponse.md) | Present for the top &#x60;read&#x60; results. Never on a researched search (&#x60;deep&#x60;), whose results carry &#x60;text&#x60;. | [optional] |
| **note** | **String** | A researched search (&#x60;deep&#x60;, gateway 0.245.0+): the source&#39;s date and how much of it was read, in the gateway&#39;s own words — and, for a page reached by following a link, the rank of the source that linked it. | [optional] |
| **state** | **String** | A researched search: how much of the source was read — &#x60;full&#x60; · &#x60;parts&#x60; (a long page: the passages that match the question) · &#x60;cut&#x60; (only its beginning could be read) · &#x60;engine&#x60; (not opened: the text the search engine sent) · &#x60;snippet&#x60; (it could not be read: the search snippet) · &#x60;unread&#x60; (not opened: the search snippet). A client meeting a value it does not know shows it as it is. Since gateway 0.245.0. | [optional] |
| **date** | **String** | A researched search: the source&#39;s date as &#x60;YYYY-MM-DD&#x60;, when the page or its result states one. Since gateway 0.245.0. | [optional] |
| **text** | **String** | A researched search: what was read of the page, for a &#x60;state&#x60; of &#x60;full&#x60;, &#x60;parts&#x60;, &#x60;cut&#x60; or &#x60;engine&#x60; — untrusted page text, as plain data. Absent for &#x60;snippet&#x60; and &#x60;unread&#x60;, whose words are in &#x60;snippet&#x60;. Since gateway 0.245.0. | [optional] |

## Example

```ruby
require 'chatpanel'

instance = ChatPanel::WebSearchResult.new(
  rank: null,
  url: null,
  title: null,
  snippet: null,
  engine: null,
  via: null,
  engines: null,
  score: null,
  published_date: null,
  read: null,
  note: null,
  state: null,
  date: null,
  text: null
)
```

