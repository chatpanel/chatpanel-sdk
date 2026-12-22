# KeptAudio

## Properties

Name | Type | Description | Notes
------------ | ------------- | ------------- | -------------
**count** | **i32** | Sessions kept. | 
**bytes** | **i64** | Their size on disk. | 
**folder** | **String** | Where they are, on this computer. | 
**open** | **i32** | Kept sessions still being recorded. | 
**forgets** | Option<**bool**> | This gateway can delete one meeting's audio (0.238.0+). | [optional]
**sessions** | [**Vec<models::KeptAudioSessionsInner>**](KeptAudioSessionsInner.md) | Newest first (at most 200). | 

[[Back to Model list]](../README.md#documentation-for-models) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to README]](../README.md)


