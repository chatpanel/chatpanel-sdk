

# DictationEditDecision


## Properties

| Name | Type | Description | Notes |
|------------ | ------------- | ------------- | -------------|
|**kind** | [**KindEnum**](#KindEnum) |  |  |
|**scope** | [**ScopeEnum**](#ScopeEnum) | scratch / replace / transform: how much it covers; from_now_on (transform) is a standing mode. |  [optional] |
|**text** | **String** | replace: the new words, as the utterance spells them. |  [optional] |
|**find** | **String** | change: the written words to swap. |  [optional] |
|**to** | **String** | change: what they become. |  [optional] |
|**speaker** | **String** | rename_speaker: the label, e.g. &#39;Speaker 3&#39;. |  [optional] |
|**name** | **String** | rename_speaker: who that speaker is. |  [optional] |
|**language** | **String** | language: an ISO 639-1 code. |  [optional] |



## Enum: KindEnum

| Name | Value |
|---- | -----|
| TEXT | &quot;text&quot; |
| SCRATCH | &quot;scratch&quot; |
| REPLACE | &quot;replace&quot; |
| CHANGE | &quot;change&quot; |
| RENAME_SPEAKER | &quot;rename_speaker&quot; |
| LANGUAGE | &quot;language&quot; |
| TRANSFORM | &quot;transform&quot; |
| TRANSFORM_STOP | &quot;transform_stop&quot; |



## Enum: ScopeEnum

| Name | Value |
|---- | -----|
| LAST_SENTENCE | &quot;last_sentence&quot; |
| LAST_PARAGRAPH | &quot;last_paragraph&quot; |
| ALL | &quot;all&quot; |
| FROM_NOW_ON | &quot;from_now_on&quot; |



