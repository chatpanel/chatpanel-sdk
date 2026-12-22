

# KeptAudio


## Properties

| Name | Type | Description | Notes |
|------------ | ------------- | ------------- | -------------|
|**count** | **Integer** | Sessions kept. |  |
|**bytes** | **Long** | Their size on disk. |  |
|**folder** | **String** | Where they are, on this computer. |  |
|**open** | **Integer** | Kept sessions still being recorded. |  |
|**forgets** | **Boolean** | This gateway can delete one meeting&#39;s audio (0.238.0+). |  [optional] |
|**sessions** | [**List&lt;KeptAudioSessionsInner&gt;**](KeptAudioSessionsInner.md) | Newest first (at most 200). |  |



