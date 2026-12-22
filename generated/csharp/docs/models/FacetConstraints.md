# ChatPanel.Sdk.Model.FacetConstraints
Who, what was done, about what — matched against the facets stored with each meeting, chat and note (who spoke which line; whether a line decides, takes something on, asks, is left unanswered, pushes back, agrees, recommends, speaks from experience, raises a concern; the record's topics; what a line carries). They re-rank the keyword results (`boost`, the default) or keep only exact matches (`filter`); records the facets alone find join within the same filters. Never the only signal: a question with none is ranked as before. 

## Properties

Name | Type | Description | Notes
------------ | ------------- | ------------- | -------------
**People** | **List&lt;string&gt;** | Names as spoken (first or full). | [optional] 
**Self** | **bool** | The person asking (\&quot;what did I promise\&quot;). | [optional] 
**Says** | **List&lt;FacetConstraints.SaysEnum&gt;** |  | [optional] 
**Owes** | **bool** | The people named owe something (an action item assigned to them). | [optional] 
**Topics** | **List&lt;string&gt;** |  | [optional] 
**Contains** | **List&lt;FacetConstraints.ContainsEnum&gt;** |  | [optional] 
**Kind** | **string** |  | [optional] 
**Terms** | **List&lt;string&gt;** | Words the matching line should carry. | [optional] 
**Mode** | **string** |  | [optional] [default to ModeEnum.Boost]

[[Back to Model list]](../../README.md#documentation-for-models) [[Back to API list]](../../README.md#documentation-for-api-endpoints) [[Back to README]](../../README.md)

