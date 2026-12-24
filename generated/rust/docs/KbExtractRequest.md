# KbExtractRequest

## Properties

Name | Type | Description | Notes
------------ | ------------- | ------------- | -------------
**schema** | Option<**std::collections::HashMap<String, serde_json::Value>**> | Any JSON Schema; its leaves are the fields, each `id` its path (`fees[].amount`). `x-unit`, `x-terms` (the words documents use), `x-avoid` (what it is mistaken for), `x-guide` (how to read it), `x-headings` (the headings it is usually set out under) and `x-same-as` (the path of the field it repeats) are read too. | [optional]
**fields** | Option<[**Vec<models::KbExtractField>**](KbExtractField.md)> |  | [optional]
**catalog** | Option<[**models::KbCatalog**](KbCatalog.md)> |  | [optional]
**groups** | Option<**Vec<String>**> | From a catalog: only the fields of these groups. | [optional]
**roles** | Option<**Vec<String>**> | From a catalog: only the fields these roles read. | [optional]
**core** | Option<**bool**> | From a catalog: only the ones marked `core`. | [optional][default to false]
**only** | Option<**Vec<String>**> | Only these: an id and everything under it, a pattern (`*.amount`), or a section's title (gateway 0.204.0+). A name that is no field is an error, never an empty run. | [optional]
**cases** | Option<[**Vec<models::KbExtractRequestCasesInner>**](KbExtractRequestCasesInner.md)> | What every field is wanted for — plans, regions, models: a name, or `{ id, names, places }` where the documents write one several ways or set it out in a part of its own. Each is answered by itself (gateway 0.204.0+). | [optional]
**scope** | Option<**String**> | What every field is about, in the documents' words — searched, and told to the model. | [optional]
**model** | Option<**String**> | A model (from `GET /v1/models`) that reads; token-gated. None: the map of evidence. | [optional]
**steps** | Option<[**models::KbExtractRequestSteps**](KbExtractRequestSteps.md)> |  | [optional]
**stream** | Option<**bool**> | Send each step and each field as it happens. | [optional][default to false]
**check_model** | Option<**String**> | Another model for the second look — a very small one calls all its own values right. | [optional]
**docs** | Option<**Vec<String>**> | Only these documents. | [optional]
**filters** | Option<[**models::KbFilters**](KbFilters.md)> |  | [optional]
**prefer** | Option<[**Vec<models::KbPreferGroup>**](KbPreferGroup.md)> | The order of authority, over the base's own: a field is looked up in one group of documents at a time, in the next only while it has no value, and in an `always` group in any case. | [optional]
**passages** | Option<**i32**> | Read at a time; the next as many when those state nothing, or while a field of many values still gains some. | [optional][default to 5]
**seek** | Option<**i32**> | When a field is still not answered: how many times the model may say where else to look — other words, a section a passage points to, the text around one — and have it searched and read (gateway 0.200.0+). | [optional][default to 2]
**follow** | Option<**i32**> | How many times to go where the words of a value send the reader - a section, a table - and read it for the same field. What the base does not hold is in `report.needs`. | [optional][default to 2]
**ref_words** | Option<**Vec<String>**> | More kinds of document these texts name by number, as they write them: `Technical Memo`. | [optional]
**parallel** | Option<**i32**> |  | [optional][default to 1]

[[Back to Model list]](../README.md#documentation-for-models) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to README]](../README.md)


