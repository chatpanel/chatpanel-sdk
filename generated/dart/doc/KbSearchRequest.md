# chatpanel.model.KbSearchRequest

## Load the model package
```dart
import 'package:chatpanel/api.dart';
```

## Properties
Name | Type | Description | Notes
------------ | ------------- | ------------- | -------------
**query** | **String** |  | 
**limit** | **int** |  | [optional] [default to 10]
**hops** | **int** | Graph expansion of the best hits; 0 = off. | [optional] [default to 1]
**docs** | **BuiltList&lt;String&gt;** | Only these documents. | [optional] 
**queries** | **BuiltList&lt;String&gt;** | The caller's own phrasings, searched too (a gateway before 0.259.0 reads the first 6). | [optional] 
**about** | **BuiltList&lt;String&gt;** | Only passages that name one of these - a model, a plan, a part number - by itself, in a range (`C-4 through C-9`) or as its family. | [optional] 
**rerank** | **bool** | `false`: skip the reranker. | [optional] [default to true]
**tables** | **bool** | Give each table passage its `table`, cell by cell, to draw it. `GET …/passages/{pid}` always has it. | [optional] [default to false]
**count** | **BuiltList&lt;String&gt;** | Words to count in every passage, not only the best. One with a capital or a figure is matched as written, any other in either case. | [optional] 
**budgetMs** | **num** |  | [optional] 
**filters** | [**KbFilters**](KbFilters.md) |  | [optional] 
**prefer** | [**BuiltList&lt;KbPreferGroup&gt;**](KbPreferGroup.md) | The order of authority, over the base's own: each step down costs a passage a few places. | [optional] 
**exclude** | **BuiltList&lt;String&gt;** | Record ids never to answer with (`chat:…`) — the conversation that is asking. | [optional] 

[[Back to Model list]](../README.md#documentation-for-models) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to README]](../README.md)


