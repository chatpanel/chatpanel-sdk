
# TaskNeed

## Properties
| Name | Type | Description | Notes |
| ------------ | ------------- | ------------- | ------------- |
| **id** | **kotlin.String** | Answer with this as needId. |  |
| **kind** | [**inline**](#Kind) |  |  |
| **prompt** | **kotlin.String** |  |  |
| **expiresAt** | **kotlin.Long** |  |  |
| **url** | **kotlin.String** |  |  [optional] |
| **commit** | [**inline**](#Commit) | An approval&#39;s kind of commit (null on other asks, and on approvals from before 0.189.0). |  [optional] |
| **choices** | [**kotlin.collections.List&lt;TaskChoice&gt;**](TaskChoice.md) |  |  [optional] |


<a id="Kind"></a>
## Enum: kind
| Name | Value |
| ---- | ----- |
| kind | takeover, approve, question |


<a id="Commit"></a>
## Enum: commit
| Name | Value |
| ---- | ----- |
| commit | submit, send-details, agree, pay, book, delete, signin, account, publish,  |



