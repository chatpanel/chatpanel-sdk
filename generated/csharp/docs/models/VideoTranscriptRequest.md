# ChatPanel.Sdk.Model.VideoTranscriptRequest
One of `url` or `path`.

## Properties

Name | Type | Description | Notes
------------ | ------------- | ------------- | -------------
**Url** | **string** | An http(s) link: a YouTube video, a media file, or a page that plays one. | [optional] 
**Path** | **string** | The full path of a video or audio file on this machine (the owner&#39;s own client, on this machine). | [optional] 
**Media** | **List&lt;string&gt;** | With &#x60;url&#x60;: addresses the person&#39;s own tab saw the page&#39;s player load, tried before the page. | [optional] 
**Title** | **string** | With &#x60;url&#x60;: what the page calls it. | [optional] 
**WaitMs** | **int** | How long the answer may be held before it is 202. | [optional] [default to 20000]

[[Back to Model list]](../../README.md#documentation-for-models) [[Back to API list]](../../README.md#documentation-for-api-endpoints) [[Back to README]](../../README.md)

