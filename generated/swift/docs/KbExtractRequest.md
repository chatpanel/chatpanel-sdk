# KbExtractRequest

## Properties
Name | Type | Description | Notes
------------ | ------------- | ------------- | -------------
**schema** | **[String: JSONValue]** | Any JSON Schema; its leaves are the fields, each &#x60;id&#x60; its path (&#x60;fees[].amount&#x60;). &#x60;x-unit&#x60;, &#x60;x-terms&#x60; (the words documents use), &#x60;x-avoid&#x60; (what it is mistaken for), &#x60;x-guide&#x60; (how to read it), &#x60;x-headings&#x60; (the headings it is usually set out under) and &#x60;x-same-as&#x60; (the path of the field it repeats) are read too. | [optional] 
**fields** | [KbExtractField] |  | [optional] 
**catalog** | [**KbCatalog**](KbCatalog.md) |  | [optional] 
**groups** | **[String]** | From a catalog: only the fields of these groups. | [optional] 
**roles** | **[String]** | From a catalog: only the fields these roles read. | [optional] 
**core** | **Bool** | From a catalog: only the ones marked &#x60;core&#x60;. | [optional] [default to false]
**only** | **[String]** | Only these: an id and everything under it, a pattern (&#x60;*.amount&#x60;), or a section&#39;s title (gateway 0.204.0+). A name that is no field is an error, never an empty run. | [optional] 
**cases** | [KbExtractRequestCasesInner] | What every field is wanted for — plans, regions, models: a name, or &#x60;{ id, names, places }&#x60; where the documents write one several ways or set it out in a part of its own. Each is answered by itself (gateway 0.204.0+). | [optional] 
**scope** | **String** | What every field is about, in the documents&#39; words — searched, and told to the model. | [optional] 
**model** | **String** | A model (from &#x60;GET /v1/models&#x60;) that reads; token-gated. None: the map of evidence. | [optional] 
**steps** | [**KbExtractRequestSteps**](KbExtractRequestSteps.md) |  | [optional] 
**stream** | **Bool** | Send each step and each field as it happens. | [optional] [default to false]
**checkModel** | **String** | Another model for the second look — a very small one calls all its own values right. | [optional] 
**docs** | **[String]** | Only these documents. | [optional] 
**filters** | [**KbFilters**](KbFilters.md) |  | [optional] 
**prefer** | [KbPreferGroup] | The order of authority, over the base&#39;s own: a field is looked up in one group of documents at a time, in the next only while it has no value, and in an &#x60;always&#x60; group in any case. | [optional] 
**passages** | **Int** | Read at a time; the next as many when those state nothing, or while a field of many values still gains some. | [optional] [default to 5]
**seek** | **Int** | When a field is still not answered: how many times the model may say where else to look — other words, a section a passage points to, the text around one — and have it searched and read (gateway 0.200.0+). | [optional] [default to 2]
**follow** | **Int** | How many times to go where the words of a value send the reader - a section, a table - and read it for the same field. What the base does not hold is in &#x60;report.needs&#x60;. | [optional] [default to 2]
**refWords** | **[String]** | More kinds of document these texts name by number, as they write them: &#x60;Technical Memo&#x60;. | [optional] 
**parallel** | **Int** |  | [optional] [default to 1]

[[Back to Model list]](../README.md#documentation-for-models) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to README]](../README.md)


