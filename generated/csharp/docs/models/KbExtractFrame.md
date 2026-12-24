# ChatPanel.Sdk.Model.KbExtractFrame
One frame of a streamed extraction.

## Properties

Name | Type | Description | Notes
------------ | ------------- | ------------- | -------------
**Type** | **string** |  | 
**At** | **string** | On a &#x60;step&#x60;: it begins, or it is over. | [optional] 
**Title** | **string** | On a &#x60;step&#x60;: the field&#39;s name. | [optional] 
**Field** | [**KbExtractFrameField**](KbExtractFrameField.md) |  | [optional] 
**Step** | **Dictionary&lt;string, Object&gt;** | &#x60;stage&#x60; (search, read, propose, confirm, seek) and what it was given and passed on; with &#x60;steps: text&#x60;, the &#x60;prompt&#x60; too. | [optional] 
**Report** | **Dictionary&lt;string, Object&gt;** | On &#x60;done&#x60;. | [optional] 
**Reach** | [**KbReach**](KbReach.md) |  | [optional] 
**Next** | **List&lt;string&gt;** | On &#x60;done&#x60;: the fields not reached. | [optional] 
**Model** | **string** |  | [optional] 
**Error** | **Dictionary&lt;string, Object&gt;** | On &#x60;error&#x60;: &#x60;message&#x60;. | [optional] 

[[Back to Model list]](../../README.md#documentation-for-models) [[Back to API list]](../../README.md#documentation-for-api-endpoints) [[Back to README]](../../README.md)

