# \PrefsApi

All URIs are relative to *http://127.0.0.1:4320*

Method | HTTP request | Description
------------- | ------------- | -------------
[**prefs_delete**](PrefsApi.md#prefs_delete) | **DELETE** /v1/prefs | Remove one section.
[**prefs_events**](PrefsApi.md#prefs_events) | **GET** /v1/prefs/events | Live — which sections another client wrote.
[**prefs_export_settings**](PrefsApi.md#prefs_export_settings) | **GET** /v1/settings/export | Every setting and key, to move to a new machine.
[**prefs_get**](PrefsApi.md#prefs_get) | **GET** /v1/prefs | The shared sections, or only their stamps.
[**prefs_import_settings**](PrefsApi.md#prefs_import_settings) | **POST** /v1/settings/import | Put an export from another machine back.
[**prefs_put**](PrefsApi.md#prefs_put) | **POST** /v1/prefs | Write sections; per-section last-writer-wins by stamp.



## prefs_delete

> models::PrefsDelete200Response prefs_delete(section)
Remove one section.

### Parameters


Name | Type | Description  | Required | Notes
------------- | ------------- | ------------- | ------------- | -------------
**section** | **String** |  | [required] |

### Return type

[**models::PrefsDelete200Response**](prefs_delete_200_response.md)

### Authorization

[gatewayToken](../README.md#gatewayToken)

### HTTP request headers

- **Content-Type**: Not defined
- **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)


## prefs_events

> String prefs_events()
Live — which sections another client wrote.

### Parameters

This endpoint does not need any parameter.

### Return type

**String**

### Authorization

[gatewayToken](../README.md#gatewayToken)

### HTTP request headers

- **Content-Type**: Not defined
- **Accept**: text/event-stream

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)


## prefs_export_settings

> models::SettingsExport prefs_export_settings()
Every setting and key, to move to a new machine.

The shared settings tree (the prefs document's sections) and the gateway's own config — destinations with their keys, search APIs with theirs, redaction, tools, sandbox hosts. What belongs to this machine (its address, tokens, Pro, the Link route, the engines the Runtime installed, paths) is left out and named in `gateway.notCarried`. The answer carries secrets: seal it (an encrypted ChatPanel backup) before it leaves the loopback.

### Parameters

This endpoint does not need any parameter.

### Return type

[**models::SettingsExport**](SettingsExport.md)

### Authorization

[tokenHeader](../README.md#tokenHeader), [gatewayToken](../README.md#gatewayToken)

### HTTP request headers

- **Content-Type**: Not defined
- **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)


## prefs_get

> models::Prefs prefs_get(section, stamps)
The shared sections, or only their stamps.

### Parameters


Name | Type | Description  | Required | Notes
------------- | ------------- | ------------- | ------------- | -------------
**section** | Option<**String**> |  |  |
**stamps** | Option<**bool**> | Only `{ revision, stamps }`. |  |

### Return type

[**models::Prefs**](Prefs.md)

### Authorization

[gatewayToken](../README.md#gatewayToken)

### HTTP request headers

- **Content-Type**: Not defined
- **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)


## prefs_import_settings

> models::SettingsImportResult prefs_import_settings(settings_import)
Put an export from another machine back.

`settings` goes to the prefs document stamped now, so every client takes it; `gateway` is merged into the config and validated as a settings save is — a refused part refuses the whole import. This machine's own address, tokens and paths are never taken from the file.

### Parameters


Name | Type | Description  | Required | Notes
------------- | ------------- | ------------- | ------------- | -------------
**settings_import** | [**SettingsImport**](SettingsImport.md) |  | [required] |

### Return type

[**models::SettingsImportResult**](SettingsImportResult.md)

### Authorization

[tokenHeader](../README.md#tokenHeader), [gatewayToken](../README.md#gatewayToken)

### HTTP request headers

- **Content-Type**: application/json
- **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)


## prefs_put

> models::PrefsWriteResult prefs_put(prefs_write)
Write sections; per-section last-writer-wins by stamp.

### Parameters


Name | Type | Description  | Required | Notes
------------- | ------------- | ------------- | ------------- | -------------
**prefs_write** | [**PrefsWrite**](PrefsWrite.md) |  | [required] |

### Return type

[**models::PrefsWriteResult**](PrefsWriteResult.md)

### Authorization

[gatewayToken](../README.md#gatewayToken)

### HTTP request headers

- **Content-Type**: application/json
- **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

