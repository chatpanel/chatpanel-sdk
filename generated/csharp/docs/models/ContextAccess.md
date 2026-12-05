# ChatPanel.Sdk.Model.ContextAccess
Who may reach the context — shown to its owner and managers only (v2, 0.156.0).

## Properties

Name | Type | Description | Notes
------------ | ------------- | ------------- | -------------
**Agents** | **List&lt;string&gt;** | Agents that may find and use it, by name; null &#x3D; none. | [optional] 
**People** | **Dictionary&lt;string, ContextAccess.InnerEnum&gt;** | A person&#39;s id or &#x60;group:&lt;id&gt;&#x60; → role. | [optional] 
**NoAccess** | **string** | What a viewer sees of a ref they cannot open in its own system. | [optional] 

[[Back to Model list]](../../README.md#documentation-for-models) [[Back to API list]](../../README.md#documentation-for-api-endpoints) [[Back to README]](../../README.md)

