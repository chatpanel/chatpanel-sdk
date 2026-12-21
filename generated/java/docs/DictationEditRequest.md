

# DictationEditRequest


## Properties

| Name | Type | Description | Notes |
|------------ | ------------- | ------------- | -------------|
|**utterance** | **String** | One finished utterance from speech-to-text, as heard (up to 2,000 characters). |  |
|**text** | **String** | What this dictation wrote so far; only its last 4,000 characters are read. |  [optional] |
|**session** | **String** | The speech session the utterance was heard on. When that session is kept (opened with &#x60;keep: true&#x60;), the decision — the line heard, the command, what the shared rules type — is written beside its audio; nothing is written for one that is not kept. |  [optional] |
|**capture** | [**CaptureEnum**](#CaptureEnum) | Where the utterance was said, for the kept record&#39;s typed text (events dictation-edit.js). Absent: dictation. |  [optional] |



## Enum: CaptureEnum

| Name | Value |
|---- | -----|
| DICTATION | &quot;dictation&quot; |
| ROOM | &quot;room&quot; |
| MEETING | &quot;meeting&quot; |



