# chatpanel.model.KbStanding

## Load the model package
```dart
import 'package:chatpanel/api.dart';
```

## Properties
Name | Type | Description | Notes
------------ | ------------- | ------------- | -------------
**state** | **String** | Only `in_force` is read by a search that asks for nothing else. | 
**from** | [**Date**](Date.md) |  | [optional] 
**to** | [**Date**](Date.md) | The first day it no longer holds. | [optional] 
**dated** | **bool** | False: nobody stated its first day. It is read, and it is not proof. | 
**basis** | **String** |  | [optional] 
**by** | **String** | The document that replaced it. | [optional] 
**why** | **String** |  | [optional] 

[[Back to Model list]](../README.md#documentation-for-models) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to README]](../README.md)


