# chatpanel.model.KbExtractRequest

## Load the model package
```dart
import 'package:chatpanel/api.dart';
```

## Properties
Name | Type | Description | Notes
------------ | ------------- | ------------- | -------------
**schema** | [**BuiltMap&lt;String, JsonObject&gt;**](JsonObject.md) | Any JSON Schema; its leaves are the fields, each `id` its path (`fees[].amount`). `x-unit`, `x-terms` (the words documents use), `x-avoid` (what it is mistaken for), `x-guide` (how to read it), `x-headings` (the headings it is usually set out under) and `x-same-as` (the path of the field it repeats) are read too. | [optional] 
**fields** | [**BuiltList&lt;KbExtractField&gt;**](KbExtractField.md) |  | [optional] 
**catalog** | [**KbCatalog**](KbCatalog.md) |  | [optional] 
**groups** | **BuiltList&lt;String&gt;** | From a catalog: only the fields of these groups. | [optional] 
**roles** | **BuiltList&lt;String&gt;** | From a catalog: only the fields these roles read. | [optional] 
**core** | **bool** | From a catalog: only the ones marked `core`. | [optional] [default to false]
**only** | **BuiltList&lt;String&gt;** | Only these: an id and everything under it, a pattern (`*.amount`), or a section's title (gateway 0.204.0+). A name that is no field is an error, never an empty run. | [optional] 
**cases** | [**BuiltList&lt;KbExtractRequestCasesInner&gt;**](KbExtractRequestCasesInner.md) | What every field is wanted for — plans, regions, models: a name, or `{ id, names, places }` where the documents write one several ways or set it out in a part of its own. Each is answered by itself (gateway 0.204.0+). | [optional] 
**scope** | **String** | What every field is about, in the documents' words — searched, and told to the model. | [optional] 
**model** | **String** | A model (from `GET /v1/models`) that reads; token-gated. None: the map of evidence. | [optional] 
**steps** | [**KbExtractRequestSteps**](KbExtractRequestSteps.md) |  | [optional] 
**stream** | **bool** | Send each step and each field as it happens. | [optional] [default to false]
**checkModel** | **String** | Another model for the second look — a very small one calls all its own values right. | [optional] 
**docs** | **BuiltList&lt;String&gt;** | Only these documents. | [optional] 
**filters** | [**KbFilters**](KbFilters.md) |  | [optional] 
**prefer** | [**BuiltList&lt;KbPreferGroup&gt;**](KbPreferGroup.md) | The order of authority, over the base's own: a field is looked up in one group of documents at a time, in the next only while it has no value, and in an `always` group in any case. | [optional] 
**passages** | **int** | Read at a time; the next as many when those state nothing, or while a field of many values still gains some. | [optional] [default to 5]
**seek** | **int** | When a field is still not answered: how many times the model may say where else to look — other words, a section a passage points to, the text around one — and have it searched and read (gateway 0.200.0+). | [optional] [default to 2]
**follow** | **int** | How many times to go where the words of a value send the reader - a section, a table - and read it for the same field. What the base does not hold is in `report.needs`. | [optional] [default to 2]
**refWords** | **BuiltList&lt;String&gt;** | More kinds of document these texts name by number, as they write them: `Technical Memo`. | [optional] 
**parallel** | **int** |  | [optional] [default to 1]

[[Back to Model list]](../README.md#documentation-for-models) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to README]](../README.md)


