# chatpanel.model.WebSearchResult

## Load the model package
```dart
import 'package:chatpanel/api.dart';
```

## Properties
Name | Type | Description | Notes
------------ | ------------- | ------------- | -------------
**rank** | **int** |  | 
**url** | **String** |  | 
**title** | **String** |  | 
**snippet** | **String** |  | 
**engine** | **String** | The engine that produced it (SearXNG: the first of `engines`; serp: the engine asked — `duckduckgo`, `startpage`, `bing`, or `api:<id>` for a search API such as `api:exa`). Since gateway 0.79.0 every result carries it; the provider id when nothing finer is known. | [optional] 
**via** | **String** | The kind of door it came through: `gateway` · `searxng` · `api` (a search API) · `page` (a results page read) · `browser` (the person's own browser). A client meeting a value it does not know shows it as it is. Since gateway 0.79.0. | [optional] 
**engines** | **BuiltList&lt;String&gt;** | Every engine that returned it — SearXNG's own, or (since gateway 0.233.0) the engines a fan-out asked. | [optional] 
**score** | **num** | SearXNG's fused score. | [optional] 
**publishedDate** | **String** |  | [optional] 
**read** | [**ReadResponse**](ReadResponse.md) | Present for the top `read` results. Never on a researched search (`deep`), whose results carry `text`. | [optional] 
**note** | **String** | A researched search (`deep`, gateway 0.245.0+): the source's date and how much of it was read, in the gateway's own words — and, for a page reached by following a link, the rank of the source that linked it. | [optional] 
**state** | **String** | A researched search: how much of the source was read — `full` · `parts` (a long page: the passages that match the question) · `cut` (only its beginning could be read) · `engine` (not opened: the text the search engine sent) · `snippet` (it could not be read: the search snippet) · `unread` (not opened: the search snippet). A client meeting a value it does not know shows it as it is. Since gateway 0.245.0. | [optional] 
**date** | **String** | A researched search: the source's date as `YYYY-MM-DD`, when the page or its result states one. Since gateway 0.245.0. | [optional] 
**text** | **String** | A researched search: what was read of the page, for a `state` of `full`, `parts`, `cut` or `engine` — untrusted page text, as plain data. Absent for `snippet` and `unread`, whose words are in `snippet`. Since gateway 0.245.0. | [optional] 

[[Back to Model list]](../README.md#documentation-for-models) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to README]](../README.md)


