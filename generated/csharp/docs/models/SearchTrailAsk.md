# ChatPanel.Sdk.Model.SearchTrailAsk

## Properties

Name | Type | Description | Notes
------------ | ------------- | ------------- | -------------
**Id** | **string** | The engine or provider asked — &#x60;searxng&#x60;, &#x60;serp&#x60;, &#x60;duckduckgo&#x60;, &#x60;startpage&#x60;, &#x60;bing&#x60;, &#x60;api:&lt;id&gt;&#x60;. | 
**Outcome** | **string** | &#x60;answered&#x60; · &#x60;empty&#x60; (answered, found nothing) · &#x60;refused&#x60; (a refusing status, a timeout or no answer at all) · &#x60;cancelled&#x60; (a fan-out had its answer first; since gateway 0.233.0). | 
**Reason** | **string** | Why it refused: &#x60;rate-limit&#x60; · &#x60;quota&#x60; · &#x60;key&#x60; · &#x60;challenge&#x60; (a bot check) · &#x60;js-only&#x60; · &#x60;blocked&#x60; · &#x60;timeout&#x60; · &#x60;network&#x60; · &#x60;server&#x60; · &#x60;paced&#x60; (held back at its own cap). Since gateway 0.233.0. | [optional] 
**Via** | **string** | &#x60;browser&#x60; when the results page was read in a browser. | [optional] 
**Ms** | **decimal** |  | [optional] 
**Found** | **int** | How many results it returned. | [optional] 
**Status** | **int** | The HTTP status of a refusal (429, 403, …), when there was one. | [optional] 
**TimedOut** | **bool** | It did not answer within its share of the budget. | [optional] 
**Network** | **bool** | It failed at the network — no status at all. | [optional] 

[[Back to Model list]](../../README.md#documentation-for-models) [[Back to API list]](../../README.md#documentation-for-api-endpoints) [[Back to README]](../../README.md)

