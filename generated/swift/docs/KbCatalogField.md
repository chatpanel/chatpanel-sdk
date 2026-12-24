# KbCatalogField

## Properties
Name | Type | Description | Notes
------------ | ------------- | ------------- | -------------
**id** | **String** | Its own within the group; where groups share it, an extraction calls it &#x60;group/id&#x60;. | 
**title** | **String** |  | [optional] 
**meaning** | **String** |  | [optional] 
**group** | **String** |  | [optional] 
**type** | **String** |  | [optional] [default to .string]
**unit** | **String** |  | [optional] 
**values** | [KbCatalogFieldValuesInner] | The choices of an &#x60;enum&#x60;: words, or &#x60;{ value, meaning }&#x60;. | [optional] 
**means** | **[String: String]** | As returned: what each choice stands for. | [optional] 
**many** | **Bool** |  | [optional] 
**min** | **Double** |  | [optional] 
**max** | **Double** |  | [optional] 
**core** | **Bool** | One of the few to read first. | [optional] 
**terms** | **[String]** | The words documents use for it: searched. | [optional] 
**avoid** | **[String]** | What it is mistaken for: told to the model, never searched. | [optional] 
**headings** | **[String]** | The headings documents usually set it out under: told to whoever chooses among titles. | [optional] 
**guide** | **String** |  | [optional] 
**sameAs** | **String** | The id of the field it repeats. | [optional] 

[[Back to Model list]](../README.md#documentation-for-models) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to README]](../README.md)


