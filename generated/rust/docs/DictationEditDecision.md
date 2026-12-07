# DictationEditDecision

## Properties

Name | Type | Description | Notes
------------ | ------------- | ------------- | -------------
**kind** | **Kind** |  (enum: text, scratch, replace, change, rename_speaker, language, transform, transform_stop) | 
**scope** | Option<**Scope**> | scratch / replace / transform: how much it covers; from_now_on (transform) is a standing mode. (enum: last_sentence, last_paragraph, all, from_now_on) | [optional]
**text** | Option<**String**> | replace: the new words, as the utterance spells them. | [optional]
**find** | Option<**String**> | change: the written words to swap. | [optional]
**to** | Option<**String**> | change: what they become. | [optional]
**speaker** | Option<**String**> | rename_speaker: the label, e.g. 'Speaker 3'. | [optional]
**name** | Option<**String**> | rename_speaker: who that speaker is. | [optional]
**language** | Option<**String**> | language: an ISO 639-1 code. | [optional]

[[Back to Model list]](../README.md#documentation-for-models) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to README]](../README.md)


