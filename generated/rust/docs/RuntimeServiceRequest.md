# RuntimeServiceRequest

## Properties

Name | Type | Description | Notes
------------ | ------------- | ------------- | -------------
**action** | Option<**Action**> |  (enum: start, stop, model, tune, profile, pull, cancel, install, update, build, remove, delete-model) | [optional][default to Start]
**model** | Option<**String**> | With `action: model` or `delete-model` — a catalogue id or a Hugging Face owner/name (a GGUF as owner/repo:QUANT). | [optional]
**force** | Option<**bool**> | With `action: start` (gateway 0.74+) — start a native model past the live-memory check (`GET /v1/runtime/plan`). | [optional]

[[Back to Model list]](../README.md#documentation-for-models) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to README]](../README.md)


