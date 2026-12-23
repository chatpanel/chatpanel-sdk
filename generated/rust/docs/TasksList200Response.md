# TasksList200Response

## Properties

Name | Type | Description | Notes
------------ | ------------- | ------------- | -------------
**ok** | **bool** |  | 
**tasks** | [**Vec<models::TaskSummary>**](TaskSummary.md) |  | 
**browser** | Option<[**models::AgentBrowserStatus**](AgentBrowserStatus.md)> |  | [optional]
**takes** | Option<**Vec<String>**> | What a task started here can be given besides its goal: `pages` · `earlier` · `bases` · `agent` (the caller may have the person's coding agent run it) · `sources` (since gateway 0.247.0). Read it before sending one of these — a gateway that does not name it drops the field. | [optional]

[[Back to Model list]](../README.md#documentation-for-models) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to README]](../README.md)


