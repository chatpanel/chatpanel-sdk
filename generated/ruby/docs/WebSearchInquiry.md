# ChatPanel::WebSearchInquiry

## Properties

| Name | Type | Description | Notes |
| ---- | ---- | ----------- | ----- |
| **queries** | **Array&lt;String&gt;** | Every query that was asked, in order — the question as written first. |  |
| **rounds** | **Integer** | Rounds of searching and reading. | [optional] |
| **read** | **Integer** | Pages opened and read (&#x60;full&#x60;, &#x60;parts&#x60; or &#x60;cut&#x60;). |  |
| **hops** | **Integer** | Pages reached by following one link from an index page. | [optional] |
| **covered** | **Boolean** | Whether what was read carries the question — the model&#39;s verdict when there is one, else the rule&#39;s (the share of the question&#39;s words the pages read carry). | [optional] |
| **verdict** | **String** | &#x60;yes&#x60;, &#x60;partly&#x60; or &#x60;no&#x60; when a model on the host judged the pages; empty when none did. The gateway&#39;s own route asks no model (0.245.x): empty. | [optional] |
| **share** | **Float** | The share of the question&#39;s words the pages read carry. Absent when nothing came back. | [optional] |
| **agree** | [**Array&lt;WebSearchInquiryAgreeInner&gt;**](WebSearchInquiryAgreeInner.md) | Figures the question is about that two or more sources state. | [optional] |
| **differ** | [**Array&lt;WebSearchInquiryDifferInner&gt;**](WebSearchInquiryDifferInner.md) | One unit with different values across sources — offered to be checked, never settled here. | [optional] |
| **findings** | [**Array&lt;WebSearchInquiryFindingsInner&gt;**](WebSearchInquiryFindingsInner.md) | What the inbound cleaner met in the pages, by code and count only — never the text. | [optional] |
| **flagged** | **Integer** | How many times the cleaner found text addressed to an assistant rather than a reader (the &#x60;addressed-to-assistant&#x60; finding). The text is still returned, as data. | [optional] |
| **ms** | **Float** |  | [optional] |

## Example

```ruby
require 'chatpanel'

instance = ChatPanel::WebSearchInquiry.new(
  queries: null,
  rounds: null,
  read: null,
  hops: null,
  covered: null,
  verdict: null,
  share: null,
  agree: null,
  differ: null,
  findings: null,
  flagged: null,
  ms: null
)
```

