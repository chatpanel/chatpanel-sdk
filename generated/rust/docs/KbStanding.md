# KbStanding

## Properties

Name | Type | Description | Notes
------------ | ------------- | ------------- | -------------
**state** | **State** | Only `in_force` is read by a search that asks for nothing else. (enum: in_force, replaced, ended, not_yet, proposed, excluded) | 
**from** | Option<**chrono::NaiveDate**> |  | [optional]
**to** | Option<**chrono::NaiveDate**> | The first day it no longer holds. | [optional]
**dated** | **bool** | False: nobody stated its first day. It is read, and it is not proof. | 
**basis** | Option<**String**> |  | [optional]
**by** | Option<**String**> | The document that replaced it. | [optional]
**why** | Option<**String**> |  | [optional]

[[Back to Model list]](../README.md#documentation-for-models) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to README]](../README.md)


