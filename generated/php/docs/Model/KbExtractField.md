# KbExtractField

## Properties

Name | Type | Description | Notes
------------ | ------------- | ------------- | -------------
**id** | **string** |  |
**title** | **string** | What the field is called; the id&#39;s words when absent. | [optional]
**description** | **string** | What it means — searched, and told to the model. | [optional]
**section** | **string** |  | [optional]
**type** | **string** |  | [optional] [default to 'string']
**values** | **string[]** | The choices of an &#x60;enum&#x60;. | [optional]
**many** | **bool** | The field may hold several values; otherwise two for one case are a conflict. | [optional] [default to false]
**min** | **float** |  | [optional]
**max** | **float** |  | [optional]
**unit** | **string** |  | [optional]
**terms** | **string[]** | Other words documents use for it: the first 15 are searched. | [optional]
**avoid** | **string[]** | What it is mistaken for: told to the model, never searched. | [optional]
**headings** | **string[]** | The headings documents usually set it out under: told to whoever chooses among titles. | [optional]
**guide** | **string** | How to read it, in plain words: told to the model. | [optional]
**same_as** | **string** | The id of the field it repeats: looked up once, answered for both (gateway 0.201.0+). | [optional]

[[Back to Model list]](../../README.md#models) [[Back to API list]](../../README.md#endpoints) [[Back to README]](../../README.md)
