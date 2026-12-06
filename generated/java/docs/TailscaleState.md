

# TailscaleState


## Properties

| Name | Type | Description | Notes |
|------------ | ------------- | ------------- | -------------|
|**state** | [**StateEnum**](#StateEnum) |  |  |
|**address** | **String** | This computer&#39;s https://…ts.net origin. |  [optional] |
|**tailnet** | **String** | The tailnet&#39;s DNS name (never its owner&#39;s email). |  [optional] |
|**serving** | **Boolean** |  |  [optional] |
|**servingOther** | **String** | Another target already on the Link path — setting up replaces it. |  [optional] |
|**why** | **String** | What the person does about a state that is not ready. |  [optional] |
|**row** | [**TailscaleStateRow**](TailscaleStateRow.md) |  |  [optional] |



## Enum: StateEnum

| Name | Value |
|---- | -----|
| MISSING | &quot;missing&quot; |
| STOPPED | &quot;stopped&quot; |
| NO_HTTPS | &quot;no-https&quot; |
| READY | &quot;ready&quot; |
| SERVING | &quot;serving&quot; |



