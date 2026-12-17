# ReadRequest

## Properties
Name | Type | Description | Notes
------------ | ------------- | ------------- | -------------
**url** | **String** | Absolute http(s) URL of a public page. | 
**format** | **String** |  | [optional] [default to .markdown]
**maxChars** | **Int** | Cut at a section boundary near this length; &#x60;truncated&#x60; says so. | [optional] 
**snippet** | **String** | A search snippet to stand in for the content when the page cannot be read. | [optional] 
**provider** | **String** | One of the providers &#x60;GET /v1/capabilities&#x60; lists for &#x60;read&#x60;; 404 otherwise. | [optional] 
**budgetMs** | **Double** | Refused before fetching if the provider&#39;s record predicts it cannot be met. | [optional] 
**listen** | **Bool** | The person asked about THIS link (gateway 0.184.0+): a recording with no captions is transcribed from its sound. Not finished in time is 503 &#x60;transcribing&#x60; with &#x60;progress&#x60;; ask again. Leave it off for reads made in bulk. | [optional] 

[[Back to Model list]](../README.md#documentation-for-models) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to README]](../README.md)


