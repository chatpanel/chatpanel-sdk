# WebSearchInquiry

## Properties

Name | Type | Description | Notes
------------ | ------------- | ------------- | -------------
**queries** | **Vec<String>** | Every query that was asked, in order — the question as written first. | 
**rounds** | Option<**i32**> | Rounds of searching and reading. | [optional]
**read** | **i32** | Pages opened and read (`full`, `parts` or `cut`). | 
**hops** | Option<**i32**> | Pages reached by following one link from an index page. | [optional]
**covered** | Option<**bool**> | Whether what was read carries the question — the model's verdict when there is one, else the rule's (the share of the question's words the pages read carry). | [optional]
**verdict** | Option<**String**> | `yes`, `partly` or `no` when a model on the host judged the pages; empty when none did. The gateway's own route asks no model (0.245.x): empty. | [optional]
**share** | Option<**f64**> | The share of the question's words the pages read carry. Absent when nothing came back. | [optional]
**agree** | Option<[**Vec<models::WebSearchInquiryAgreeInner>**](WebSearchInquiryAgreeInner.md)> | Figures the question is about that two or more sources state. | [optional]
**differ** | Option<[**Vec<models::WebSearchInquiryDifferInner>**](WebSearchInquiryDifferInner.md)> | One unit with different values across sources — offered to be checked, never settled here. | [optional]
**findings** | Option<[**Vec<models::WebSearchInquiryFindingsInner>**](WebSearchInquiryFindingsInner.md)> | What the inbound cleaner met in the pages, by code and count only — never the text. | [optional]
**flagged** | Option<**i32**> | How many times the cleaner found text addressed to an assistant rather than a reader (the `addressed-to-assistant` finding). The text is still returned, as data. | [optional]
**ms** | Option<**f64**> |  | [optional]

[[Back to Model list]](../README.md#documentation-for-models) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to README]](../README.md)


