# KbExtractFrame

## Properties

Name | Type | Description | Notes
------------ | ------------- | ------------- | -------------
**type** | **string** |  |
**at** | **string** | On a &#x60;step&#x60;: it begins, or it is over. | [optional]
**title** | **string** | On a &#x60;step&#x60;: the field&#39;s name. | [optional]
**field** | [**\ChatPanelSdk\Model\KbExtractFrameField**](KbExtractFrameField.md) |  | [optional]
**step** | **array<string,mixed>** | &#x60;stage&#x60; (search, read, propose, confirm, seek) and what it was given and passed on; with &#x60;steps: text&#x60;, the &#x60;prompt&#x60; too. | [optional]
**report** | **array<string,mixed>** | On &#x60;done&#x60;. | [optional]
**reach** | [**\ChatPanelSdk\Model\KbReach**](KbReach.md) |  | [optional]
**next** | **string[]** | On &#x60;done&#x60;: the fields not reached. | [optional]
**model** | **string** |  | [optional]
**error** | **array<string,mixed>** | On &#x60;error&#x60;: &#x60;message&#x60;. | [optional]

[[Back to Model list]](../../README.md#models) [[Back to API list]](../../README.md#endpoints) [[Back to README]](../../README.md)
