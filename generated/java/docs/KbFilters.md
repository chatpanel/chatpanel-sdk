

# KbFilters

Structure filters (gateway 0.147.0): only passages on pages [from, to], with a printed page label, in a section whose path contains a string, of one form, in documents of these types.

## Properties

| Name | Type | Description | Notes |
|------------ | ------------- | ------------- | -------------|
|**pages** | **List&lt;Integer&gt;** |  |  [optional] |
|**label** | **String** |  |  [optional] |
|**section** | **String** |  |  [optional] |
|**form** | [**FormEnum**](#FormEnum) |  |  [optional] |
|**types** | **List&lt;String&gt;** |  |  [optional] |
|**docs** | **List&lt;String&gt;** |  |  [optional] |
|**notDocs** | **List&lt;String&gt;** | Never these (gateway 0.207.0+). |  [optional] |
|**tags** | **List&lt;String&gt;** | Only documents with one of these tags (gateway 0.207.0+). |  [optional] |
|**notTags** | **List&lt;String&gt;** | Never documents with one of these tags (gateway 0.207.0+). |  [optional] |
|**policy** | [**PolicyEnum**](#PolicyEnum) | &#x60;off&#x60;: look past the base&#39;s saved policy (gateway 0.207.0+). |  [optional] |
|**asOf** | **LocalDate** | Read each document&#39;s version that held on this day (gateway 0.203.0+); without it, the one that holds now. |  [optional] |
|**versions** | [**VersionsEnum**](#VersionsEnum) | &#x60;all&#x60;: every version, the past ones marked &#x60;past&#x60; (gateway 0.203.0+). |  [optional] |



## Enum: FormEnum

| Name | Value |
|---- | -----|
| PROSE | &quot;prose&quot; |
| LIST | &quot;list&quot; |
| TABLE | &quot;table&quot; |



## Enum: PolicyEnum

| Name | Value |
|---- | -----|
| ON | &quot;on&quot; |
| OFF | &quot;off&quot; |



## Enum: VersionsEnum

| Name | Value |
|---- | -----|
| CURRENT | &quot;current&quot; |
| ALL | &quot;all&quot; |



