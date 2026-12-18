

# TaskNeed


## Properties

| Name | Type | Description | Notes |
|------------ | ------------- | ------------- | -------------|
|**id** | **String** | Answer with this as needId. |  |
|**kind** | [**KindEnum**](#KindEnum) |  |  |
|**prompt** | **String** |  |  |
|**url** | **String** |  |  [optional] |
|**expiresAt** | **Long** |  |  |
|**choices** | [**List&lt;TaskChoice&gt;**](TaskChoice.md) |  |  [optional] |



## Enum: KindEnum

| Name | Value |
|---- | -----|
| TAKEOVER | &quot;takeover&quot; |
| APPROVE | &quot;approve&quot; |
| QUESTION | &quot;question&quot; |



