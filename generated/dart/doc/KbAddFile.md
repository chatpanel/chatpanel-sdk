# chatpanel.model.KbAddFile

## Load the model package
```dart
import 'package:chatpanel/api.dart';
```

## Properties
Name | Type | Description | Notes
------------ | ------------- | ------------- | -------------
**path** | **String** |  | 
**title** | **String** |  | [optional] 
**url** | **String** | The http(s) address it came from, kept with the document. Added again from the same address, unchanged content adds nothing and changed content is the next version of it (gateway 0.203.0+). | [optional] 
**pages** | **String** | Read only these pages of it — `1-386`, `2, 10-14`; they keep their numbers. For a file that reprints another document, or one no longer in force (gateway 0.205.0+). | [optional] 
**work** | **String** | What it is a version of, when its address does not say: editions published at addresses of their own. | [optional] 
**validFrom** | [**Date**](Date.md) | The day it took effect. Without one, the day it was first added stands in. | [optional] 
**validTo** | [**Date**](Date.md) | The first day it no longer holds. | [optional] 
**tags** | **BuiltList&lt;String&gt;** | The caller's own words for what it is — what `filters.tags`, a policy and `prefer` go by (gateway 0.207.0+). | [optional] 
**proposed** | **bool** | Published, not adopted: it holds on no day (gateway 0.207.0+). | [optional] 
**basis** | **String** | What its dates rest on (gateway 0.207.0+). | [optional] 

[[Back to Model list]](../README.md#documentation-for-models) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to README]](../README.md)


