

# TaskNeed


## Properties

| Name | Type | Description | Notes |
|------------ | ------------- | ------------- | -------------|
|**id** | **String** | Answer with this as needId. |  |
|**kind** | [**KindEnum**](#KindEnum) |  |  |
|**prompt** | **String** |  |  |
|**url** | **String** |  |  [optional] |
|**commit** | [**CommitEnum**](#CommitEnum) | An approval&#39;s kind of commit (null on other asks, and on approvals from before 0.189.0). |  [optional] |
|**expiresAt** | **Long** |  |  |
|**choices** | [**List&lt;TaskChoice&gt;**](TaskChoice.md) |  |  [optional] |



## Enum: KindEnum

| Name | Value |
|---- | -----|
| TAKEOVER | &quot;takeover&quot; |
| APPROVE | &quot;approve&quot; |
| QUESTION | &quot;question&quot; |



## Enum: CommitEnum

| Name | Value |
|---- | -----|
| SUBMIT | &quot;submit&quot; |
| SEND_DETAILS | &quot;send-details&quot; |
| AGREE | &quot;agree&quot; |
| PAY | &quot;pay&quot; |
| BOOK | &quot;book&quot; |
| DELETE | &quot;delete&quot; |
| SIGNIN | &quot;signin&quot; |
| ACCOUNT | &quot;account&quot; |
| PUBLISH | &quot;publish&quot; |



