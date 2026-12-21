# DictationEditRequest

## Properties

Name | Type | Description | Notes
------------ | ------------- | ------------- | -------------
**utterance** | **string** | One finished utterance from speech-to-text, as heard (up to 2,000 characters). |
**text** | **string** | What this dictation wrote so far; only its last 4,000 characters are read. | [optional]
**session** | **string** | The speech session the utterance was heard on. When that session is kept (opened with &#x60;keep: true&#x60;), the decision — the line heard, the command, what the shared rules type — is written beside its audio; nothing is written for one that is not kept. | [optional]
**capture** | **string** | Where the utterance was said, for the kept record&#39;s typed text (events dictation-edit.js). Absent: dictation. | [optional]

[[Back to Model list]](../../README.md#models) [[Back to API list]](../../README.md#endpoints) [[Back to README]](../../README.md)
