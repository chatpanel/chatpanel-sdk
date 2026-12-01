# KnowledgeSync200Response

## Properties

Name | Type | Description | Notes
------------ | ------------- | ------------- | -------------
**folder** | **string** | The folder as resolved (its real path). |
**added** | **array<string,mixed>[]** | Files read for the first time: { id, title, pages, chunks, path }. |
**changed** | **array<string,mixed>[]** | Files read again because their size or time moved: { id, title, pages, chunks, replaced, path }. |
**removed** | **string[]** | Files gone from the folder |
**same** | **int** | Files unchanged — not opened. |
**skipped** | **array<string,mixed>[]** | Files left out and why: { path, why }. | [optional]
**embedded** | **int** |  | [optional]
**made** | **bool** | True when this sync made the base. | [optional]
**kb** | **array<string,mixed>** | The base&#39;s status after the sync. |
**ms** | **int** |  | [optional]

[[Back to Model list]](../../README.md#models) [[Back to API list]](../../README.md#endpoints) [[Back to README]](../../README.md)
