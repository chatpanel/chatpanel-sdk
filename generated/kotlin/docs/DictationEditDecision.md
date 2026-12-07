
# DictationEditDecision

## Properties
| Name | Type | Description | Notes |
| ------------ | ------------- | ------------- | ------------- |
| **kind** | [**inline**](#Kind) |  |  |
| **scope** | [**inline**](#Scope) | scratch / replace / transform: how much it covers; from_now_on (transform) is a standing mode. |  [optional] |
| **text** | **kotlin.String** | replace: the new words, as the utterance spells them. |  [optional] |
| **find** | **kotlin.String** | change: the written words to swap. |  [optional] |
| **to** | **kotlin.String** | change: what they become. |  [optional] |
| **speaker** | **kotlin.String** | rename_speaker: the label, e.g. &#39;Speaker 3&#39;. |  [optional] |
| **name** | **kotlin.String** | rename_speaker: who that speaker is. |  [optional] |
| **language** | **kotlin.String** | language: an ISO 639-1 code. |  [optional] |


<a id="Kind"></a>
## Enum: kind
| Name | Value |
| ---- | ----- |
| kind | text, scratch, replace, change, rename_speaker, language, transform, transform_stop |


<a id="Scope"></a>
## Enum: scope
| Name | Value |
| ---- | ----- |
| scope | last_sentence, last_paragraph, all, from_now_on |



