# ChatPanel.Sdk.Model.KbExtractField

## Properties

Name | Type | Description | Notes
------------ | ------------- | ------------- | -------------
**Id** | **string** |  | 
**Title** | **string** | What the field is called; the id&#39;s words when absent. | [optional] 
**Description** | **string** | What it means — searched, and told to the model. | [optional] 
**Section** | **string** |  | [optional] 
**Type** | **string** |  | [optional] [default to TypeEnum.String]
**Values** | **List&lt;string&gt;** | The choices of an &#x60;enum&#x60;. | [optional] 
**Many** | **bool** | The field may hold several values; otherwise two for one case are a conflict. | [optional] [default to false]
**Min** | **decimal** |  | [optional] 
**Max** | **decimal** |  | [optional] 
**Unit** | **string** |  | [optional] 
**Terms** | **List&lt;string&gt;** | Other words documents use for it: the first 15 are searched. | [optional] 
**Avoid** | **List&lt;string&gt;** | What it is mistaken for: told to the model, never searched. | [optional] 
**Headings** | **List&lt;string&gt;** | The headings documents usually set it out under: told to whoever chooses among titles. | [optional] 
**Guide** | **string** | How to read it, in plain words: told to the model. | [optional] 
**SameAs** | **string** | The id of the field it repeats: looked up once, answered for both (gateway 0.201.0+). | [optional] 

[[Back to Model list]](../../README.md#documentation-for-models) [[Back to API list]](../../README.md#documentation-for-api-endpoints) [[Back to README]](../../README.md)

