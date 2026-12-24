

# KbStatus


## Properties

| Name | Type | Description | Notes |
|------------ | ------------- | ------------- | -------------|
|**id** | **String** |  |  |
|**name** | **String** |  |  |
|**v** | **Integer** |  |  [optional] |
|**createdAt** | **Long** |  |  [optional] |
|**updatedAt** | **Long** |  |  [optional] |
|**docs** | **Integer** |  |  |
|**chunks** | **Integer** |  |  |
|**notes** | **Integer** |  |  |
|**proposed** | **Integer** | Notes awaiting acceptance. |  [optional] |
|**readBefore** | **Integer** | Documents an older reader read: a sync with &#x60;rebuild&#x60; reads them again. |  [optional] |
|**vectors** | **Integer** |  |  |
|**model** | **String** | The embedding model the vectors came from. |  [optional] |
|**dims** | **Integer** |  |  [optional] |
|**embed** | [**EmbedEnum**](#EmbedEnum) |  |  [optional] |
|**entities** | **Integer** |  |  |
|**edges** | **Integer** |  |  |
|**reach** | **String** | The tightest provenance of its documents (&#x60;internal&#x60;, &#x60;web&#x60;, or empty). |  [optional] |
|**access** | [**KbAccess**](KbAccess.md) |  |  [optional] |
|**instructions** | [**KbInstructions**](KbInstructions.md) |  |  [optional] |
|**policy** | [**KbPolicy**](KbPolicy.md) |  |  [optional] |
|**catalog** | [**KbCatalogSummary**](KbCatalogSummary.md) |  |  [optional] |
|**canInstruct** | **Boolean** | May this caller set the base&#39;s instructions (GET /v1/kb/{id} only). |  [optional] |
|**documents** | [**List&lt;KbDocument&gt;**](KbDocument.md) |  |  |
|**records** | [**KbRecordCounts**](KbRecordCounts.md) |  |  [optional] |
|**bytes** | **Long** | On disk. |  [optional] |
|**dir** | **String** | The folder on disk — to a caller with the token only. |  [optional] |



## Enum: EmbedEnum

| Name | Value |
|---- | -----|
| AUTO | &quot;auto&quot; |
| FALSE | &quot;false&quot; |



