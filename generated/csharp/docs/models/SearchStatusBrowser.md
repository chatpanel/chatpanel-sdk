# ChatPanel.Sdk.Model.SearchStatusBrowser
Which browser, if any, reads a results page that refused a plain request. Since gateway 0.243.0.

## Properties

Name | Type | Description | Notes
------------ | ------------- | ------------- | -------------
**Setting** | **string** | What the person chose: &#x60;own&#x60; (the default) · &#x60;separate&#x60; · &#x60;off&#x60;. | [optional] 
**Lane** | **string** | What reads them now: &#x60;own&#x60; (their browser, in the background) · &#x60;separate&#x60; (the gateway&#39;s own profile) · &#x60;http&#x60; (no browser). | [optional] 
**Says** | **string** | The same in a sentence, for a person. | [optional] 
**Own** | [**SearchStatusBrowserOwn**](SearchStatusBrowserOwn.md) |  | [optional] 
**Separate** | [**SearchStatusBrowserSeparate**](SearchStatusBrowserSeparate.md) |  | [optional] 

[[Back to Model list]](../../README.md#documentation-for-models) [[Back to API list]](../../README.md#documentation-for-api-endpoints) [[Back to README]](../../README.md)

