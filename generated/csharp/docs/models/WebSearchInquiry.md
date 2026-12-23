# ChatPanel.Sdk.Model.WebSearchInquiry
What a researched search (`deep`) did — counts, the queries asked and the verdict. Nothing a page wrote is in it but the figures under `agree` and `differ`.

## Properties

Name | Type | Description | Notes
------------ | ------------- | ------------- | -------------
**Queries** | **List&lt;string&gt;** | Every query that was asked, in order — the question as written first. | 
**Read** | **int** | Pages opened and read (&#x60;full&#x60;, &#x60;parts&#x60; or &#x60;cut&#x60;). | 
**Rounds** | **int** | Rounds of searching and reading. | [optional] 
**Hops** | **int** | Pages reached by following one link from an index page. | [optional] 
**Covered** | **bool** | Whether what was read carries the question — the model&#39;s verdict when there is one, else the rule&#39;s (the share of the question&#39;s words the pages read carry). | [optional] 
**Verdict** | **string** | &#x60;yes&#x60;, &#x60;partly&#x60; or &#x60;no&#x60; when a model on the host judged the pages; empty when none did. The gateway&#39;s own route asks no model (0.245.x): empty. | [optional] 
**Share** | **decimal** | The share of the question&#39;s words the pages read carry. Absent when nothing came back. | [optional] 
**Agree** | [**List&lt;WebSearchInquiryAgreeInner&gt;**](WebSearchInquiryAgreeInner.md) | Figures the question is about that two or more sources state. | [optional] 
**Differ** | [**List&lt;WebSearchInquiryDifferInner&gt;**](WebSearchInquiryDifferInner.md) | One unit with different values across sources — offered to be checked, never settled here. | [optional] 
**Findings** | [**List&lt;WebSearchInquiryFindingsInner&gt;**](WebSearchInquiryFindingsInner.md) | What the inbound cleaner met in the pages, by code and count only — never the text. | [optional] 
**Flagged** | **int** | How many times the cleaner found text addressed to an assistant rather than a reader (the &#x60;addressed-to-assistant&#x60; finding). The text is still returned, as data. | [optional] 
**Ms** | **decimal** |  | [optional] 

[[Back to Model list]](../../README.md#documentation-for-models) [[Back to API list]](../../README.md#documentation-for-api-endpoints) [[Back to README]](../../README.md)

