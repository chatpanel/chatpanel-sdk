# chatpanel.model.KbCatalogField

## Load the model package
```dart
import 'package:chatpanel/api.dart';
```

## Properties
Name | Type | Description | Notes
------------ | ------------- | ------------- | -------------
**id** | **String** | Its own within the group; where groups share it, an extraction calls it `group/id`. | 
**title** | **String** |  | [optional] 
**meaning** | **String** |  | [optional] 
**group** | **String** |  | [optional] 
**type** | **String** |  | [optional] [default to 'string']
**unit** | **String** |  | [optional] 
**values** | [**BuiltList&lt;KbCatalogFieldValuesInner&gt;**](KbCatalogFieldValuesInner.md) | The choices of an `enum`: words, or `{ value, meaning }`. | [optional] 
**means** | **BuiltMap&lt;String, String&gt;** | As returned: what each choice stands for. | [optional] 
**many** | **bool** |  | [optional] 
**min** | **num** |  | [optional] 
**max** | **num** |  | [optional] 
**core** | **bool** | One of the few to read first. | [optional] 
**terms** | **BuiltList&lt;String&gt;** | The words documents use for it: searched. | [optional] 
**avoid** | **BuiltList&lt;String&gt;** | What it is mistaken for: told to the model, never searched. | [optional] 
**headings** | **BuiltList&lt;String&gt;** | The headings documents usually set it out under: told to whoever chooses among titles. | [optional] 
**guide** | **String** |  | [optional] 
**sameAs** | **String** | The id of the field it repeats. | [optional] 

[[Back to Model list]](../README.md#documentation-for-models) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to README]](../README.md)


