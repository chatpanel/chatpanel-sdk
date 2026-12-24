# KbExtractFrame

## Properties
Name | Type | Description | Notes
------------ | ------------- | ------------- | -------------
**type** | **String** |  | 
**at** | **String** | On a &#x60;step&#x60;: it begins, or it is over. | [optional] 
**title** | **String** | On a &#x60;step&#x60;: the field&#39;s name. | [optional] 
**field** | [**KbExtractFrameField**](KbExtractFrameField.md) |  | [optional] 
**step** | **[String: JSONValue?]** | &#x60;stage&#x60; (search, read, propose, confirm, seek) and what it was given and passed on; with &#x60;steps: text&#x60;, the &#x60;prompt&#x60; too. | [optional] 
**report** | **[String: JSONValue?]** | On &#x60;done&#x60;. | [optional] 
**reach** | [**KbReach**](KbReach.md) |  | [optional] 
**next** | **[String]** | On &#x60;done&#x60;: the fields not reached. | [optional] 
**model** | **String** |  | [optional] 
**error** | **[String: JSONValue?]** | On &#x60;error&#x60;: &#x60;message&#x60;. | [optional] 

[[Back to Model list]](../README.md#documentation-for-models) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to README]](../README.md)


