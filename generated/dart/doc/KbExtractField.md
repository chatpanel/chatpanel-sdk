# chatpanel.model.KbExtractField

## Load the model package
```dart
import 'package:chatpanel/api.dart';
```

## Properties
Name | Type | Description | Notes
------------ | ------------- | ------------- | -------------
**id** | **String** |  | 
**title** | **String** | What the field is called; the id's words when absent. | [optional] 
**description** | **String** | What it means — searched, and told to the model. | [optional] 
**section** | **String** |  | [optional] 
**type** | **String** |  | [optional] [default to 'string']
**values** | **BuiltList&lt;String&gt;** | The choices of an `enum`. | [optional] 
**many** | **bool** | The field may hold several values; otherwise two for one case are a conflict. | [optional] [default to false]
**min** | **num** |  | [optional] 
**max** | **num** |  | [optional] 
**unit** | **String** |  | [optional] 
**terms** | **BuiltList&lt;String&gt;** | Other words documents use for it: the first 15 are searched. | [optional] 
**avoid** | **BuiltList&lt;String&gt;** | What it is mistaken for: told to the model, never searched. | [optional] 
**headings** | **BuiltList&lt;String&gt;** | The headings documents usually set it out under: told to whoever chooses among titles. | [optional] 
**guide** | **String** | How to read it, in plain words: told to the model. | [optional] 
**sameAs** | **String** | The id of the field it repeats: looked up once, answered for both (gateway 0.201.0+). | [optional] 

[[Back to Model list]](../README.md#documentation-for-models) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to README]](../README.md)


