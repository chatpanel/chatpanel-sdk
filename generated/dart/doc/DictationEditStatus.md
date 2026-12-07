# chatpanel.model.DictationEditStatus

## Load the model package
```dart
import 'package:chatpanel/api.dart';
```

## Properties
Name | Type | Description | Notes
------------ | ------------- | ------------- | -------------
**state** | **String** | ready, loading, downloading, error or off (not started yet). | 
**ok** | **bool** |  | [optional] 
**model** | **String** |  | 
**error** | **String** |  | [optional] 
**available** | **bool** | false on the standalone binary, which cannot run the model. | [optional] 
**approxMB** | **num** |  | [optional] 
**enabled** | **bool** |  | 
**onDisk** | **bool** |  | 
**configured** | **bool** |  | [optional] 

[[Back to Model list]](../README.md#documentation-for-models) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to README]](../README.md)


