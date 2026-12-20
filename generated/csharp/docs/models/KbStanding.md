# ChatPanel.Sdk.Model.KbStanding
Whether a document holds today, since when, and what that rests on.

## Properties

Name | Type | Description | Notes
------------ | ------------- | ------------- | -------------
**State** | **string** | Only &#x60;in_force&#x60; is read by a search that asks for nothing else. | 
**Dated** | **bool** | False: nobody stated its first day. It is read, and it is not proof. | 
**From** | **DateOnly** |  | [optional] 
**To** | **DateOnly** | The first day it no longer holds. | [optional] 
**Basis** | **string** |  | [optional] 
**By** | **string** | The document that replaced it. | [optional] 
**Why** | **string** |  | [optional] 

[[Back to Model list]](../../README.md#documentation-for-models) [[Back to API list]](../../README.md#documentation-for-api-endpoints) [[Back to README]](../../README.md)

