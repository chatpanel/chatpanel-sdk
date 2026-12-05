

# KbInstructions

A base's own instructions for the model that answers from it, set by its administrator.

## Properties

| Name | Type | Description | Notes |
|------------ | ------------- | ------------- | -------------|
|**text** | **String** |  |  |
|**personal** | [**PersonalEnum**](#PersonalEnum) | &#x60;off&#x60;: a person&#39;s own instructions are not sent with this base. |  |
|**at** | **Long** | When they were last set (ms since the epoch). |  [optional] |



## Enum: PersonalEnum

| Name | Value |
|---- | -----|
| ALLOW | &quot;allow&quot; |
| FALSE | &quot;false&quot; |



