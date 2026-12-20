

# KbStanding

Whether a document holds today, since when, and what that rests on.

## Properties

| Name | Type | Description | Notes |
|------------ | ------------- | ------------- | -------------|
|**state** | [**StateEnum**](#StateEnum) | Only &#x60;in_force&#x60; is read by a search that asks for nothing else. |  |
|**from** | **LocalDate** |  |  [optional] |
|**to** | **LocalDate** | The first day it no longer holds. |  [optional] |
|**dated** | **Boolean** | False: nobody stated its first day. It is read, and it is not proof. |  |
|**basis** | **String** |  |  [optional] |
|**by** | **String** | The document that replaced it. |  [optional] |
|**why** | **String** |  |  [optional] |



## Enum: StateEnum

| Name | Value |
|---- | -----|
| IN_FORCE | &quot;in_force&quot; |
| REPLACED | &quot;replaced&quot; |
| ENDED | &quot;ended&quot; |
| NOT_YET | &quot;not_yet&quot; |
| PROPOSED | &quot;proposed&quot; |
| EXCLUDED | &quot;excluded&quot; |



