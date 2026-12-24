# KbExtractField

## Properties

Name | Type | Description | Notes
------------ | ------------- | ------------- | -------------
**id** | **String** |  | 
**title** | Option<**String**> | What the field is called; the id's words when absent. | [optional]
**description** | Option<**String**> | What it means — searched, and told to the model. | [optional]
**section** | Option<**String**> |  | [optional]
**r#type** | Option<**Type**> |  (enum: string, number, integer, boolean, enum, date) | [optional][default to String]
**values** | Option<**Vec<String>**> | The choices of an `enum`. | [optional]
**many** | Option<**bool**> | The field may hold several values; otherwise two for one case are a conflict. | [optional][default to false]
**min** | Option<**f64**> |  | [optional]
**max** | Option<**f64**> |  | [optional]
**unit** | Option<**String**> |  | [optional]
**terms** | Option<**Vec<String>**> | Other words documents use for it: the first 15 are searched. | [optional]
**avoid** | Option<**Vec<String>**> | What it is mistaken for: told to the model, never searched. | [optional]
**headings** | Option<**Vec<String>**> | The headings documents usually set it out under: told to whoever chooses among titles. | [optional]
**guide** | Option<**String**> | How to read it, in plain words: told to the model. | [optional]
**same_as** | Option<**String**> | The id of the field it repeats: looked up once, answered for both (gateway 0.201.0+). | [optional]

[[Back to Model list]](../README.md#documentation-for-models) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to README]](../README.md)


