# chatpanel.model.KbStatus

## Load the model package
```dart
import 'package:chatpanel/api.dart';
```

## Properties
Name | Type | Description | Notes
------------ | ------------- | ------------- | -------------
**id** | **String** |  | 
**name** | **String** |  | 
**v** | **int** |  | [optional] 
**createdAt** | **int** |  | [optional] 
**updatedAt** | **int** |  | [optional] 
**docs** | **int** |  | 
**chunks** | **int** |  | 
**notes** | **int** |  | 
**proposed** | **int** | Notes awaiting acceptance. | [optional] 
**readBefore** | **int** | Documents an older reader read: a sync with `rebuild` reads them again. | [optional] 
**vectors** | **int** |  | 
**model** | **String** | The embedding model the vectors came from. | [optional] 
**dims** | **int** |  | [optional] 
**embed** | **String** |  | [optional] 
**entities** | **int** |  | 
**edges** | **int** |  | 
**reach** | **String** | The tightest provenance of its documents (`internal`, `web`, or empty). | [optional] 
**access** | [**KbAccess**](KbAccess.md) |  | [optional] 
**instructions** | [**KbInstructions**](KbInstructions.md) |  | [optional] 
**policy** | [**KbPolicy**](KbPolicy.md) |  | [optional] 
**catalog** | [**KbCatalogSummary**](KbCatalogSummary.md) |  | [optional] 
**canInstruct** | **bool** | May this caller set the base's instructions (GET /v1/kb/{id} only). | [optional] 
**documents** | [**BuiltList&lt;KbDocument&gt;**](KbDocument.md) |  | 
**records** | [**KbRecordCounts**](KbRecordCounts.md) |  | [optional] 
**bytes** | **int** | On disk. | [optional] 
**dir** | **String** | The folder on disk — to a caller with the token only. | [optional] 

[[Back to Model list]](../README.md#documentation-for-models) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to README]](../README.md)


