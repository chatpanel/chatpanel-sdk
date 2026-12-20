# ChatPanel.Sdk.Model.KbPolicy
What a base is read from. `tags`/`docs`: only these. `notTags`/`notDocs`: never these, whatever else allows them. A request's own filters narrow it further; `filters.policy: off` looks past it.

## Properties

Name | Type | Description | Notes
------------ | ------------- | ------------- | -------------
**Tags** | **List&lt;string&gt;** |  | [optional] 
**NotTags** | **List&lt;string&gt;** |  | [optional] 
**Docs** | **List&lt;string&gt;** |  | [optional] 
**NotDocs** | **List&lt;string&gt;** |  | [optional] 
**Prefer** | [**List&lt;KbPreferGroup&gt;**](KbPreferGroup.md) | The order of authority, the first step the most authoritative. | [optional] 

[[Back to Model list]](../../README.md#documentation-for-models) [[Back to API list]](../../README.md#documentation-for-api-endpoints) [[Back to README]](../../README.md)

