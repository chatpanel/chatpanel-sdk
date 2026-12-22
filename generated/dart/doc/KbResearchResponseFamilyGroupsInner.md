# chatpanel.model.KbResearchResponseFamilyGroupsInner

## Load the model package
```dart
import 'package:chatpanel/api.dart';
```

## Properties
Name | Type | Description | Notes
------------ | ------------- | ------------- | -------------
**id** | **String** | The table's passage id. | 
**name** | **String** | What names its schedule: its lead-in lines (and, for columns, its own first heading). | 
**page** | **int** |  | 
**section** | **String** |  | [optional] 
**cite** | **String** |  | 
**head** | **String** | The table's header row. | [optional] 
**rows** | **BuiltList&lt;String&gt;** | Its rows, cells joined by ` | `, in the document's words. | 
**also** | [**BuiltList&lt;KbResearchResponseFamilyGroupsInnerAlsoInner&gt;**](KbResearchResponseFamilyGroupsInnerAlsoInner.md) | The other schedules whose rows are the same. | 

[[Back to Model list]](../README.md#documentation-for-models) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to README]](../README.md)


