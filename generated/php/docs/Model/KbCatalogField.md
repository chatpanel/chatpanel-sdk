# KbCatalogField

## Properties

Name | Type | Description | Notes
------------ | ------------- | ------------- | -------------
**id** | **string** | Its own within the group; where groups share it, an extraction calls it &#x60;group/id&#x60;. |
**title** | **string** |  | [optional]
**meaning** | **string** |  | [optional]
**group** | **string** |  | [optional]
**type** | **string** |  | [optional] [default to 'string']
**unit** | **string** |  | [optional]
**values** | [**\ChatPanelSdk\Model\KbCatalogFieldValuesInner[]**](KbCatalogFieldValuesInner.md) | The choices of an &#x60;enum&#x60;: words, or &#x60;{ value, meaning }&#x60;. | [optional]
**means** | **array<string,string>** | As returned: what each choice stands for. | [optional]
**many** | **bool** |  | [optional]
**min** | **float** |  | [optional]
**max** | **float** |  | [optional]
**core** | **bool** | One of the few to read first. | [optional]
**terms** | **string[]** | The words documents use for it: searched. | [optional]
**avoid** | **string[]** | What it is mistaken for: told to the model, never searched. | [optional]
**headings** | **string[]** | The headings documents usually set it out under: told to whoever chooses among titles. | [optional]
**guide** | **string** |  | [optional]
**same_as** | **string** | The id of the field it repeats. | [optional]

[[Back to Model list]](../../README.md#models) [[Back to API list]](../../README.md#endpoints) [[Back to README]](../../README.md)
