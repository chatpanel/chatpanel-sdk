

# VideoTranscriptRequest

One of `url` or `path`.

## Properties

| Name | Type | Description | Notes |
|------------ | ------------- | ------------- | -------------|
|**url** | **String** | An http(s) link: a YouTube video, a media file, or a page that plays one. |  [optional] |
|**path** | **String** | The full path of a video or audio file on this machine (the owner&#39;s own client, on this machine). |  [optional] |
|**media** | **List&lt;String&gt;** | With &#x60;url&#x60;: addresses the person&#39;s own tab saw the page&#39;s player load, tried before the page. |  [optional] |
|**title** | **String** | With &#x60;url&#x60;: what the page calls it. |  [optional] |
|**waitMs** | **Integer** | How long the answer may be held before it is 202. |  [optional] |



