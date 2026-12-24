# KbCatalogField

## Properties

Name | Type | Description | Notes
------------ | ------------- | ------------- | -------------
**id** | **String** | Its own within the group; where groups share it, an extraction calls it `group/id`. | 
**title** | Option<**String**> |  | [optional]
**meaning** | Option<**String**> |  | [optional]
**group** | Option<**String**> |  | [optional]
**r#type** | Option<**Type**> |  (enum: string, number, integer, boolean, enum, date) | [optional][default to String]
**unit** | Option<**String**> |  | [optional]
**values** | Option<[**Vec<models::KbCatalogFieldValuesInner>**](KbCatalogFieldValuesInner.md)> | The choices of an `enum`: words, or `{ value, meaning }`. | [optional]
**means** | Option<**std::collections::HashMap<String, String>**> | As returned: what each choice stands for. | [optional]
**many** | Option<**bool**> |  | [optional]
**min** | Option<**f64**> |  | [optional]
**max** | Option<**f64**> |  | [optional]
**core** | Option<**bool**> | One of the few to read first. | [optional]
**terms** | Option<**Vec<String>**> | The words documents use for it: searched. | [optional]
**avoid** | Option<**Vec<String>**> | What it is mistaken for: told to the model, never searched. | [optional]
**headings** | Option<**Vec<String>**> | The headings documents usually set it out under: told to whoever chooses among titles. | [optional]
**guide** | Option<**String**> |  | [optional]
**same_as** | Option<**String**> | The id of the field it repeats. | [optional]

[[Back to Model list]](../README.md#documentation-for-models) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to README]](../README.md)


