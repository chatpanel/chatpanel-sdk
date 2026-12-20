
# KbFilters

## Properties
| Name | Type | Description | Notes |
| ------------ | ------------- | ------------- | ------------- |
| **pages** | **kotlin.collections.List&lt;kotlin.Int&gt;** |  |  [optional] |
| **label** | **kotlin.String** |  |  [optional] |
| **section** | **kotlin.String** |  |  [optional] |
| **form** | [**inline**](#Form) |  |  [optional] |
| **types** | **kotlin.collections.List&lt;kotlin.String&gt;** |  |  [optional] |
| **docs** | **kotlin.collections.List&lt;kotlin.String&gt;** |  |  [optional] |
| **notDocs** | **kotlin.collections.List&lt;kotlin.String&gt;** | Never these (gateway 0.207.0+). |  [optional] |
| **tags** | **kotlin.collections.List&lt;kotlin.String&gt;** | Only documents with one of these tags (gateway 0.207.0+). |  [optional] |
| **notTags** | **kotlin.collections.List&lt;kotlin.String&gt;** | Never documents with one of these tags (gateway 0.207.0+). |  [optional] |
| **policy** | [**inline**](#Policy) | &#x60;off&#x60;: look past the base&#39;s saved policy (gateway 0.207.0+). |  [optional] |
| **asOf** | [**java.time.LocalDate**](java.time.LocalDate.md) | Read each document&#39;s version that held on this day (gateway 0.203.0+); without it, the one that holds now. |  [optional] |
| **versions** | [**inline**](#Versions) | &#x60;all&#x60;: every version, the past ones marked &#x60;past&#x60; (gateway 0.203.0+). |  [optional] |


<a id="Form"></a>
## Enum: form
| Name | Value |
| ---- | ----- |
| form | prose, list, table |


<a id="Policy"></a>
## Enum: policy
| Name | Value |
| ---- | ----- |
| policy | on, off |


<a id="Versions"></a>
## Enum: versions
| Name | Value |
| ---- | ----- |
| versions | current, all |



