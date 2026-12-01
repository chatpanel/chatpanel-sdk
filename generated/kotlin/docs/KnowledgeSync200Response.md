
# KnowledgeSync200Response

## Properties
| Name | Type | Description | Notes |
| ------------ | ------------- | ------------- | ------------- |
| **folder** | **kotlin.String** | The folder as resolved (its real path). |  |
| **added** | **kotlin.collections.List&lt;kotlin.collections.Map&lt;kotlin.String, kotlin.Any?&gt;&gt;** | Files read for the first time: { id, title, pages, chunks, path }. |  |
| **changed** | **kotlin.collections.List&lt;kotlin.collections.Map&lt;kotlin.String, kotlin.Any&gt;&gt;** | Files read again because their size or time moved: { id, title, pages, chunks, replaced, path }. |  |
| **removed** | **kotlin.collections.List&lt;kotlin.String&gt;** | Files gone from the folder |  |
| **same** | **kotlin.Int** | Files unchanged — not opened. |  |
| **kb** | [**kotlin.collections.Map&lt;kotlin.String, kotlin.Any?&gt;**](kotlin.Any.md) | The base&#39;s status after the sync. |  |
| **skipped** | **kotlin.collections.List&lt;kotlin.collections.Map&lt;kotlin.String, kotlin.Any&gt;&gt;** | Files left out and why: { path, why }. |  [optional] |
| **embedded** | **kotlin.Int** |  |  [optional] |
| **made** | **kotlin.Boolean** | True when this sync made the base. |  [optional] |
| **ms** | **kotlin.Int** |  |  [optional] |



