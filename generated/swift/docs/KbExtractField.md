# KbExtractField

## Properties
Name | Type | Description | Notes
------------ | ------------- | ------------- | -------------
**id** | **String** |  | 
**title** | **String** | What the field is called; the id&#39;s words when absent. | [optional] 
**description** | **String** | What it means — searched, and told to the model. | [optional] 
**section** | **String** |  | [optional] 
**type** | **String** |  | [optional] [default to .string]
**values** | **[String]** | The choices of an &#x60;enum&#x60;. | [optional] 
**many** | **Bool** | The field may hold several values; otherwise two for one case are a conflict. | [optional] [default to false]
**min** | **Double** |  | [optional] 
**max** | **Double** |  | [optional] 
**unit** | **String** |  | [optional] 
**terms** | **[String]** | Other words documents use for it: the first 15 are searched. | [optional] 
**avoid** | **[String]** | What it is mistaken for: told to the model, never searched. | [optional] 
**headings** | **[String]** | The headings documents usually set it out under: told to whoever chooses among titles. | [optional] 
**guide** | **String** | How to read it, in plain words: told to the model. | [optional] 
**sameAs** | **String** | The id of the field it repeats: looked up once, answered for both (gateway 0.201.0+). | [optional] 

[[Back to Model list]](../README.md#documentation-for-models) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to README]](../README.md)


