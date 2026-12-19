# ChatPanel.Sdk.Model.Schedule
When — wall clock, in the gateway's local time. `once` takes `at`; `interval` `everyMs`; `daily` `hour`, `minute` and `weekdaysOnly`; `weekly` also `weekday` (Sunday = 0); `cron` a five-field `expr`.

## Properties

Name | Type | Description | Notes
------------ | ------------- | ------------- | -------------
**Kind** | **string** |  | 
**At** | **long** |  | [optional] 
**EveryMs** | **int** |  | [optional] 
**Hour** | **int** |  | [optional] 
**Minute** | **int** |  | [optional] 
**Weekday** | **int** |  | [optional] 
**WeekdaysOnly** | **bool** |  | [optional] 
**Expr** | **string** |  | [optional] 

[[Back to Model list]](../../README.md#documentation-for-models) [[Back to API list]](../../README.md#documentation-for-api-endpoints) [[Back to README]](../../README.md)

