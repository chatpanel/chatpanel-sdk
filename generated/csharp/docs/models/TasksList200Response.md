# ChatPanel.Sdk.Model.TasksList200Response

## Properties

Name | Type | Description | Notes
------------ | ------------- | ------------- | -------------
**Ok** | **bool** |  | 
**Tasks** | [**List&lt;TaskSummary&gt;**](TaskSummary.md) |  | 
**Browser** | [**AgentBrowserStatus**](AgentBrowserStatus.md) |  | [optional] 
**Takes** | **List&lt;string&gt;** | What a task started here can be given besides its goal: &#x60;pages&#x60; · &#x60;earlier&#x60; · &#x60;bases&#x60; · &#x60;agent&#x60; (the caller may have the person&#39;s coding agent run it) · &#x60;sources&#x60; (since gateway 0.247.0). Read it before sending one of these — a gateway that does not name it drops the field. | [optional] 

[[Back to Model list]](../../README.md#documentation-for-models) [[Back to API list]](../../README.md#documentation-for-api-endpoints) [[Back to README]](../../README.md)

