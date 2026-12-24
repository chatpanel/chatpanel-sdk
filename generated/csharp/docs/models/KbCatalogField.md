# ChatPanel.Sdk.Model.KbCatalogField

## Properties

Name | Type | Description | Notes
------------ | ------------- | ------------- | -------------
**Id** | **string** | Its own within the group; where groups share it, an extraction calls it &#x60;group/id&#x60;. | 
**Title** | **string** |  | [optional] 
**Meaning** | **string** |  | [optional] 
**Group** | **string** |  | [optional] 
**Type** | **string** |  | [optional] [default to TypeEnum.String]
**Unit** | **string** |  | [optional] 
**Values** | [**List&lt;KbCatalogFieldValuesInner&gt;**](KbCatalogFieldValuesInner.md) | The choices of an &#x60;enum&#x60;: words, or &#x60;{ value, meaning }&#x60;. | [optional] 
**Means** | **Dictionary&lt;string, string&gt;** | As returned: what each choice stands for. | [optional] 
**Many** | **bool** |  | [optional] 
**Min** | **decimal** |  | [optional] 
**Max** | **decimal** |  | [optional] 
**Core** | **bool** | One of the few to read first. | [optional] 
**Terms** | **List&lt;string&gt;** | The words documents use for it: searched. | [optional] 
**Avoid** | **List&lt;string&gt;** | What it is mistaken for: told to the model, never searched. | [optional] 
**Headings** | **List&lt;string&gt;** | The headings documents usually set it out under: told to whoever chooses among titles. | [optional] 
**Guide** | **string** |  | [optional] 
**SameAs** | **string** | The id of the field it repeats. | [optional] 

[[Back to Model list]](../../README.md#documentation-for-models) [[Back to API list]](../../README.md#documentation-for-api-endpoints) [[Back to README]](../../README.md)

