# chatpanel.model.WebSearchInquiry

## Load the model package
```dart
import 'package:chatpanel/api.dart';
```

## Properties
Name | Type | Description | Notes
------------ | ------------- | ------------- | -------------
**queries** | **BuiltList&lt;String&gt;** | Every query that was asked, in order — the question as written first. | 
**rounds** | **int** | Rounds of searching and reading. | [optional] 
**read** | **int** | Pages opened and read (`full`, `parts` or `cut`). | 
**hops** | **int** | Pages reached by following one link from an index page. | [optional] 
**covered** | **bool** | Whether what was read carries the question — the model's verdict when there is one, else the rule's (the share of the question's words the pages read carry). | [optional] 
**verdict** | **String** | `yes`, `partly` or `no` when a model on the host judged the pages; empty when none did. The gateway's own route asks no model (0.245.x): empty. | [optional] 
**share** | **num** | The share of the question's words the pages read carry. Absent when nothing came back. | [optional] 
**agree** | [**BuiltList&lt;WebSearchInquiryAgreeInner&gt;**](WebSearchInquiryAgreeInner.md) | Figures the question is about that two or more sources state. | [optional] 
**differ** | [**BuiltList&lt;WebSearchInquiryDifferInner&gt;**](WebSearchInquiryDifferInner.md) | One unit with different values across sources — offered to be checked, never settled here. | [optional] 
**findings** | [**BuiltList&lt;WebSearchInquiryFindingsInner&gt;**](WebSearchInquiryFindingsInner.md) | What the inbound cleaner met in the pages, by code and count only — never the text. | [optional] 
**flagged** | **int** | How many times the cleaner found text addressed to an assistant rather than a reader (the `addressed-to-assistant` finding). The text is still returned, as data. | [optional] 
**ms** | **num** |  | [optional] 

[[Back to Model list]](../README.md#documentation-for-models) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to README]](../README.md)


