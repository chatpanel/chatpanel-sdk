# ChatPanel.Sdk.Model.DictationEditRequest

## Properties

Name | Type | Description | Notes
------------ | ------------- | ------------- | -------------
**Utterance** | **string** | One finished utterance from speech-to-text, as heard (up to 2,000 characters). | 
**Text** | **string** | What this dictation wrote so far; only its last 4,000 characters are read. | [optional] 
**Session** | **string** | The speech session the utterance was heard on. When that session is kept (opened with &#x60;keep: true&#x60;), the decision — the line heard, the command, what the shared rules type — is written beside its audio; nothing is written for one that is not kept. | [optional] 
**Capture** | **string** | Where the utterance was said, for the kept record&#39;s typed text (events dictation-edit.js). Absent: dictation. | [optional] 

[[Back to Model list]](../../README.md#documentation-for-models) [[Back to API list]](../../README.md#documentation-for-api-endpoints) [[Back to README]](../../README.md)

