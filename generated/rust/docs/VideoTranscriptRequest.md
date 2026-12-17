# VideoTranscriptRequest

## Properties

Name | Type | Description | Notes
------------ | ------------- | ------------- | -------------
**url** | Option<**String**> | An http(s) link: a YouTube video, a media file, or a page that plays one. | [optional]
**path** | Option<**String**> | The full path of a video or audio file on this machine (the owner's own client, on this machine). | [optional]
**media** | Option<**Vec<String>**> | With `url`: addresses the person's own tab saw the page's player load, tried before the page. | [optional]
**title** | Option<**String**> | With `url`: what the page calls it. | [optional]
**wait_ms** | Option<**i32**> | How long the answer may be held before it is 202. | [optional][default to 20000]

[[Back to Model list]](../README.md#documentation-for-models) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to README]](../README.md)


