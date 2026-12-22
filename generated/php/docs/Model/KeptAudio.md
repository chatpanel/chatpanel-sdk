# KeptAudio

## Properties

Name | Type | Description | Notes
------------ | ------------- | ------------- | -------------
**count** | **int** | Sessions kept. |
**bytes** | **int** | Their size on disk. |
**folder** | **string** | Where they are, on this computer. |
**open** | **int** | Kept sessions still being recorded. |
**forgets** | **bool** | This gateway can delete one meeting&#39;s audio (0.238.0+). | [optional]
**sessions** | [**\ChatPanelSdk\Model\KeptAudioSessionsInner[]**](KeptAudioSessionsInner.md) | Newest first (at most 200). |

[[Back to Model list]](../../README.md#models) [[Back to API list]](../../README.md#endpoints) [[Back to README]](../../README.md)
