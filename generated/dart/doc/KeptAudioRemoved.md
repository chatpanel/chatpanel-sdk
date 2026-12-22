# chatpanel.model.KeptAudioRemoved

## Load the model package
```dart
import 'package:chatpanel/api.dart';
```

## Properties
Name | Type | Description | Notes
------------ | ------------- | ------------- | -------------
**ok** | **bool** |  | [optional] 
**removed** | **int** | Sessions deleted. | 
**failed** | **int** | Sessions that could not be deleted; tried again at the next deletion or sweep. | 
**recording** | **int** | Sessions still recording; deleted when they end. | 

[[Back to Model list]](../README.md#documentation-for-models) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to README]](../README.md)


