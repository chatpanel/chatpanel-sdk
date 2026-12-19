# chatpanel.model.TaskNeed

## Load the model package
```dart
import 'package:chatpanel/api.dart';
```

## Properties
Name | Type | Description | Notes
------------ | ------------- | ------------- | -------------
**id** | **String** | Answer with this as needId. | 
**kind** | **String** |  | 
**prompt** | **String** |  | 
**url** | **String** |  | [optional] 
**commit** | **String** | An approval's kind of commit (null on other asks, and on approvals from before 0.189.0). | [optional] 
**expiresAt** | **int** |  | 
**choices** | [**BuiltList&lt;TaskChoice&gt;**](TaskChoice.md) |  | [optional] 

[[Back to Model list]](../README.md#documentation-for-models) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to README]](../README.md)


