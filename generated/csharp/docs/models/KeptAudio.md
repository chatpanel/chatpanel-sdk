# ChatPanel.Sdk.Model.KeptAudio

## Properties

Name | Type | Description | Notes
------------ | ------------- | ------------- | -------------
**Count** | **int** | Sessions kept. | 
**Bytes** | **long** | Their size on disk. | 
**Folder** | **string** | Where they are, on this computer. | 
**Open** | **int** | Kept sessions still being recorded. | 
**Sessions** | [**List&lt;KeptAudioSessionsInner&gt;**](KeptAudioSessionsInner.md) | Newest first (at most 200). | 
**Forgets** | **bool** | This gateway can delete one meeting&#39;s audio (0.238.0+). | [optional] 

[[Back to Model list]](../../README.md#documentation-for-models) [[Back to API list]](../../README.md#documentation-for-api-endpoints) [[Back to README]](../../README.md)

