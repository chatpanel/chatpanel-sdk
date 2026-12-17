

# KbCard


## Properties

| Name | Type | Description | Notes |
|------------ | ------------- | ------------- | -------------|
|**id** | **String** |  |  |
|**name** | **String** |  |  |
|**kind** | [**KindEnum**](#KindEnum) | &#x60;team&#x60;: copied from a bucket by revision; &#x60;remote&#x60;: held on another gateway. |  |
|**gateway** | **String** | The gateway that holds a remote base. |  [optional] |
|**docs** | **Integer** |  |  [optional] |
|**pages** | **Integer** |  |  [optional] |
|**chunks** | **Integer** |  |  [optional] |
|**vectors** | **Integer** |  |  [optional] |
|**entities** | **Integer** |  |  [optional] |
|**notes** | **Integer** |  |  [optional] |
|**coverage** | **Integer** | Percent of passages meaning search reaches. |  [optional] |
|**types** | [**List&lt;KbCardTypesInner&gt;**](KbCardTypesInner.md) |  |  [optional] |
|**records** | [**KbRecordCounts**](KbRecordCounts.md) |  |  [optional] |
|**strip** | [**List&lt;KbCardStripInner&gt;**](KbCardStripInner.md) |  |  [optional] |
|**health** | [**List&lt;KbCardHealthInner&gt;**](KbCardHealthInner.md) |  |  [optional] |
|**pill** | [**KbCardPill**](KbCardPill.md) |  |  [optional] |
|**updatedAt** | **Long** |  |  [optional] |
|**syncedAt** | **Long** |  |  [optional] |
|**team** | [**KbCardTeam**](KbCardTeam.md) |  |  [optional] |
|**reveal** | **Boolean** | Whether this computer has a file to show. |  [optional] |



## Enum: KindEnum

| Name | Value |
|---- | -----|
| LOCAL | &quot;local&quot; |
| TEAM | &quot;team&quot; |
| REMOTE | &quot;remote&quot; |



