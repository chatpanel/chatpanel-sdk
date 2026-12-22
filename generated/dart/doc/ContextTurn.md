# chatpanel.model.ContextTurn

## Load the model package
```dart
import 'package:chatpanel/api.dart';
```

## Properties
Name | Type | Description | Notes
------------ | ------------- | ------------- | -------------
**ids** | **BuiltList&lt;String&gt;** | The binders' members — searched first and only. | [optional] 
**line** | **String** | One line for the hint on the last user message. | [optional] 
**instructions** | **String** | The binders' instructions | [optional] 
**bases** | [**BuiltList&lt;ContextTurnBasesInner&gt;**](ContextTurnBasesInner.md) |  | [optional] 
**folders** | [**BuiltList&lt;ContextTurnFoldersInner&gt;**](ContextTurnFoldersInner.md) | Folders on the caller's computer its refs point at — browsed by the turn's read-only file tools, never indexed. | [optional] 
**closed** | [**ContextTurnClosed**](ContextTurnClosed.md) |  | [optional] 
**tools** | [**ContextTurnTools**](ContextTurnTools.md) |  | [optional] 
**names** | **BuiltList&lt;String&gt;** |  | [optional] 
**contextIds** | **BuiltList&lt;String&gt;** |  | [optional] 

[[Back to Model list]](../README.md#documentation-for-models) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to README]](../README.md)


