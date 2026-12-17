
# KbCard

## Properties
| Name | Type | Description | Notes |
| ------------ | ------------- | ------------- | ------------- |
| **id** | **kotlin.String** |  |  |
| **name** | **kotlin.String** |  |  |
| **kind** | [**inline**](#Kind) | &#x60;team&#x60;: copied from a bucket by revision; &#x60;remote&#x60;: held on another gateway. |  |
| **gateway** | **kotlin.String** | The gateway that holds a remote base. |  [optional] |
| **docs** | **kotlin.Int** |  |  [optional] |
| **pages** | **kotlin.Int** |  |  [optional] |
| **chunks** | **kotlin.Int** |  |  [optional] |
| **vectors** | **kotlin.Int** |  |  [optional] |
| **entities** | **kotlin.Int** |  |  [optional] |
| **notes** | **kotlin.Int** |  |  [optional] |
| **coverage** | **kotlin.Int** | Percent of passages meaning search reaches. |  [optional] |
| **types** | [**kotlin.collections.List&lt;KbCardTypesInner&gt;**](KbCardTypesInner.md) |  |  [optional] |
| **records** | [**KbRecordCounts**](KbRecordCounts.md) |  |  [optional] |
| **strip** | [**kotlin.collections.List&lt;KbCardStripInner&gt;**](KbCardStripInner.md) |  |  [optional] |
| **health** | [**kotlin.collections.List&lt;KbCardHealthInner&gt;**](KbCardHealthInner.md) |  |  [optional] |
| **pill** | [**KbCardPill**](KbCardPill.md) |  |  [optional] |
| **updatedAt** | **kotlin.Long** |  |  [optional] |
| **syncedAt** | **kotlin.Long** |  |  [optional] |
| **team** | [**KbCardTeam**](KbCardTeam.md) |  |  [optional] |
| **reveal** | **kotlin.Boolean** | Whether this computer has a file to show. |  [optional] |


<a id="Kind"></a>
## Enum: kind
| Name | Value |
| ---- | ----- |
| kind | local, team, remote |



