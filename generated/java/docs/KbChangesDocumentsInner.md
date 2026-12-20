

# KbChangesDocumentsInner


## Properties

| Name | Type | Description | Notes |
|------------ | ------------- | ------------- | -------------|
|**doc** | **String** |  |  |
|**title** | **String** |  |  |
|**work** | **String** |  |  [optional] |
|**is** | [**IsEnum**](#IsEnum) |  |  |
|**before** | **String** | The version it is compared with. |  [optional] |
|**holds** | **Boolean** |  |  |
|**same** | **Integer** | Statements in both. |  |
|**changed** | [**List&lt;KbStatement&gt;**](KbStatement.md) |  |  |
|**added** | [**List&lt;KbStatement&gt;**](KbStatement.md) |  |  |
|**removed** | [**List&lt;KbStatement&gt;**](KbStatement.md) |  |  |
|**more** | **Map&lt;String, Integer&gt;** |  |  [optional] |



## Enum: IsEnum

| Name | Value |
|---- | -----|
| NEW | &quot;new&quot; |
| VERSION | &quot;version&quot; |



