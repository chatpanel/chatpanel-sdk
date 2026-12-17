# chatpanel.model.KbCard

## Load the model package
```dart
import 'package:chatpanel/api.dart';
```

## Properties
Name | Type | Description | Notes
------------ | ------------- | ------------- | -------------
**id** | **String** |  | 
**name** | **String** |  | 
**kind** | **String** | `team`: copied from a bucket by revision; `remote`: held on another gateway. | 
**gateway** | **String** | The gateway that holds a remote base. | [optional] 
**docs** | **int** |  | [optional] 
**pages** | **int** |  | [optional] 
**chunks** | **int** |  | [optional] 
**vectors** | **int** |  | [optional] 
**entities** | **int** |  | [optional] 
**notes** | **int** |  | [optional] 
**coverage** | **int** | Percent of passages meaning search reaches. | [optional] 
**types** | [**BuiltList&lt;KbCardTypesInner&gt;**](KbCardTypesInner.md) |  | [optional] 
**records** | [**KbRecordCounts**](KbRecordCounts.md) |  | [optional] 
**strip** | [**BuiltList&lt;KbCardStripInner&gt;**](KbCardStripInner.md) |  | [optional] 
**health** | [**BuiltList&lt;KbCardHealthInner&gt;**](KbCardHealthInner.md) |  | [optional] 
**pill** | [**KbCardPill**](KbCardPill.md) |  | [optional] 
**updatedAt** | **int** |  | [optional] 
**syncedAt** | **int** |  | [optional] 
**team** | [**KbCardTeam**](KbCardTeam.md) |  | [optional] 
**reveal** | **bool** | Whether this computer has a file to show. | [optional] 

[[Back to Model list]](../README.md#documentation-for-models) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to README]](../README.md)


