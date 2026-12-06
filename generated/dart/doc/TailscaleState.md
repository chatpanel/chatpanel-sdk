# chatpanel.model.TailscaleState

## Load the model package
```dart
import 'package:chatpanel/api.dart';
```

## Properties
Name | Type | Description | Notes
------------ | ------------- | ------------- | -------------
**state** | **String** |  | 
**address** | **String** | This computer's https://…ts.net origin. | [optional] 
**tailnet** | **String** | The tailnet's DNS name (never its owner's email). | [optional] 
**serving** | **bool** |  | [optional] 
**servingOther** | **String** | Another target already on the Link path — setting up replaces it. | [optional] 
**why** | **String** | What the person does about a state that is not ready. | [optional] 
**row** | [**TailscaleStateRow**](TailscaleStateRow.md) |  | [optional] 

[[Back to Model list]](../README.md#documentation-for-models) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to README]](../README.md)


