
# KbStanding

## Properties
| Name | Type | Description | Notes |
| ------------ | ------------- | ------------- | ------------- |
| **state** | [**inline**](#State) | Only &#x60;in_force&#x60; is read by a search that asks for nothing else. |  |
| **dated** | **kotlin.Boolean** | False: nobody stated its first day. It is read, and it is not proof. |  |
| **from** | [**java.time.LocalDate**](java.time.LocalDate.md) |  |  [optional] |
| **to** | [**java.time.LocalDate**](java.time.LocalDate.md) | The first day it no longer holds. |  [optional] |
| **basis** | **kotlin.String** |  |  [optional] |
| **by** | **kotlin.String** | The document that replaced it. |  [optional] |
| **why** | **kotlin.String** |  |  [optional] |


<a id="State"></a>
## Enum: state
| Name | Value |
| ---- | ----- |
| state | in_force, replaced, ended, not_yet, proposed, excluded |



