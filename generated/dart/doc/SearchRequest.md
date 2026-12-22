# chatpanel.model.SearchRequest

## Load the model package
```dart
import 'package:chatpanel/api.dart';
```

## Properties
Name | Type | Description | Notes
------------ | ------------- | ------------- | -------------
**type** | [**RecordType**](RecordType.md) |  | [optional] 
**since** | **int** | ms since epoch | [optional] 
**before** | **int** | ms since epoch | [optional] 
**limit** | **int** |  | [optional] [default to 10]
**query** | **String** |  | 
**offset** | **int** |  | [optional] [default to 0]
**facets** | [**FacetConstraints**](FacetConstraints.md) |  | [optional] 

[[Back to Model list]](../README.md#documentation-for-models) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to README]](../README.md)


