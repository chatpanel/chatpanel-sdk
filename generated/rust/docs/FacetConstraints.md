# FacetConstraints

## Properties

Name | Type | Description | Notes
------------ | ------------- | ------------- | -------------
**people** | Option<**Vec<String>**> | Names as spoken (first or full). | [optional]
**param_self** | Option<**bool**> | The person asking (\"what did I promise\"). | [optional]
**says** | Option<**Vec<Says>**> |  (enum: decision, commitment, action, question, unanswered, disagreement, agreement, recommendation, experience, concern) | [optional]
**owes** | Option<**bool**> | The people named owe something (an action item assigned to them). | [optional]
**topics** | Option<**Vec<String>**> |  | [optional]
**contains** | Option<**Vec<Contains>**> |  (enum: link, figure, date, code) | [optional]
**kind** | Option<**Kind**> |  (enum: meeting, chat, note) | [optional]
**terms** | Option<**Vec<String>**> | Words the matching line should carry. | [optional]
**mode** | Option<**Mode**> |  (enum: boost, filter) | [optional][default to Boost]

[[Back to Model list]](../README.md#documentation-for-models) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to README]](../README.md)


