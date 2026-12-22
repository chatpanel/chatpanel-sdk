
# KeptAudio

## Properties
| Name | Type | Description | Notes |
| ------------ | ------------- | ------------- | ------------- |
| **count** | **kotlin.Int** | Sessions kept. |  |
| **bytes** | **kotlin.Long** | Their size on disk. |  |
| **folder** | **kotlin.String** | Where they are, on this computer. |  |
| **&#x60;open&#x60;** | **kotlin.Int** | Kept sessions still being recorded. |  |
| **sessions** | [**kotlin.collections.List&lt;KeptAudioSessionsInner&gt;**](KeptAudioSessionsInner.md) | Newest first (at most 200). |  |
| **forgets** | **kotlin.Boolean** | This gateway can delete one meeting&#39;s audio (0.238.0+). |  [optional] |



