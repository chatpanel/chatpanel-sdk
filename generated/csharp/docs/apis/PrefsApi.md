# ChatPanel.Sdk.Api.PrefsApi

All URIs are relative to *http://127.0.0.1:4320*

| Method | HTTP request | Description |
|--------|--------------|-------------|
| [**PrefsDelete**](PrefsApi.md#prefsdelete) | **DELETE** /v1/prefs | Remove one section. |
| [**PrefsEvents**](PrefsApi.md#prefsevents) | **GET** /v1/prefs/events | Live — which sections another client wrote. |
| [**PrefsExportSettings**](PrefsApi.md#prefsexportsettings) | **GET** /v1/settings/export | Every setting and key, to move to a new machine. |
| [**PrefsGet**](PrefsApi.md#prefsget) | **GET** /v1/prefs | The shared sections, or only their stamps. |
| [**PrefsImportSettings**](PrefsApi.md#prefsimportsettings) | **POST** /v1/settings/import | Put an export from another machine back. |
| [**PrefsPut**](PrefsApi.md#prefsput) | **POST** /v1/prefs | Write sections; per-section last-writer-wins by stamp. |

<a id="prefsdelete"></a>
# **PrefsDelete**
> PrefsDelete200Response PrefsDelete (string section)

Remove one section.


### Parameters

| Name | Type | Description | Notes |
|------|------|-------------|-------|
| **section** | **string** |  |  |

### Return type

[**PrefsDelete200Response**](PrefsDelete200Response.md)

### Authorization

[gatewayToken](../README.md#gatewayToken)

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json


### HTTP response details
| Status code | Description | Response headers |
|-------------|-------------|------------------|
| **200** | Whether it existed. |  -  |

[[Back to top]](#) [[Back to API list]](../../README.md#documentation-for-api-endpoints) [[Back to Model list]](../../README.md#documentation-for-models) [[Back to README]](../../README.md)

<a id="prefsevents"></a>
# **PrefsEvents**
> string PrefsEvents ()

Live — which sections another client wrote.


### Parameters
This endpoint does not need any parameter.
### Return type

**string**

### Authorization

[gatewayToken](../README.md#gatewayToken)

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: text/event-stream


### HTTP response details
| Status code | Description | Response headers |
|-------------|-------------|------------------|
| **200** | &#x60;{ type: hello, revision, stamps }&#x60; first, then &#x60;{ type: changed, ... }&#x60;. |  -  |

[[Back to top]](#) [[Back to API list]](../../README.md#documentation-for-api-endpoints) [[Back to Model list]](../../README.md#documentation-for-models) [[Back to README]](../../README.md)

<a id="prefsexportsettings"></a>
# **PrefsExportSettings**
> SettingsExport PrefsExportSettings ()

Every setting and key, to move to a new machine.

The shared settings tree (the prefs document's sections) and the gateway's own config — destinations with their keys, search APIs with theirs, redaction, tools, sandbox hosts. What belongs to this machine (its address, tokens, Pro, the Link route, the engines the Runtime installed, paths) is left out and named in `gateway.notCarried`. The answer carries secrets: seal it (an encrypted ChatPanel backup) before it leaves the loopback.


### Parameters
This endpoint does not need any parameter.
### Return type

[**SettingsExport**](SettingsExport.md)

### Authorization

[tokenHeader](../README.md#tokenHeader), [gatewayToken](../README.md#gatewayToken)

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json


### HTTP response details
| Status code | Description | Response headers |
|-------------|-------------|------------------|
| **200** | The settings and the gateway&#39;s part. |  -  |
| **403** | The caller lacks the token this route needs. |  -  |

[[Back to top]](#) [[Back to API list]](../../README.md#documentation-for-api-endpoints) [[Back to Model list]](../../README.md#documentation-for-models) [[Back to README]](../../README.md)

<a id="prefsget"></a>
# **PrefsGet**
> Prefs PrefsGet (string section = null, bool stamps = null)

The shared sections, or only their stamps.


### Parameters

| Name | Type | Description | Notes |
|------|------|-------------|-------|
| **section** | **string** |  | [optional]  |
| **stamps** | **bool** | Only &#x60;{ revision, stamps }&#x60;. | [optional]  |

### Return type

[**Prefs**](Prefs.md)

### Authorization

[gatewayToken](../README.md#gatewayToken)

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json


### HTTP response details
| Status code | Description | Response headers |
|-------------|-------------|------------------|
| **200** | The sections. |  -  |

[[Back to top]](#) [[Back to API list]](../../README.md#documentation-for-api-endpoints) [[Back to Model list]](../../README.md#documentation-for-models) [[Back to README]](../../README.md)

<a id="prefsimportsettings"></a>
# **PrefsImportSettings**
> SettingsImportResult PrefsImportSettings (SettingsImport settingsImport)

Put an export from another machine back.

`settings` goes to the prefs document stamped now, so every client takes it; `gateway` is merged into the config and validated as a settings save is — a refused part refuses the whole import. This machine's own address, tokens and paths are never taken from the file.


### Parameters

| Name | Type | Description | Notes |
|------|------|-------------|-------|
| **settingsImport** | [**SettingsImport**](SettingsImport.md) |  |  |

### Return type

[**SettingsImportResult**](SettingsImportResult.md)

### Authorization

[tokenHeader](../README.md#tokenHeader), [gatewayToken](../README.md#gatewayToken)

### HTTP request headers

 - **Content-Type**: application/json
 - **Accept**: application/json


### HTTP response details
| Status code | Description | Response headers |
|-------------|-------------|------------------|
| **200** | What was restored and what needs redoing on this machine. |  -  |
| **400** | An error, in the gateway&#39;s words. |  -  |
| **403** | The caller lacks the token this route needs. |  -  |

[[Back to top]](#) [[Back to API list]](../../README.md#documentation-for-api-endpoints) [[Back to Model list]](../../README.md#documentation-for-models) [[Back to README]](../../README.md)

<a id="prefsput"></a>
# **PrefsPut**
> PrefsWriteResult PrefsPut (PrefsWrite prefsWrite)

Write sections; per-section last-writer-wins by stamp.


### Parameters

| Name | Type | Description | Notes |
|------|------|-------------|-------|
| **prefsWrite** | [**PrefsWrite**](PrefsWrite.md) |  |  |

### Return type

[**PrefsWriteResult**](PrefsWriteResult.md)

### Authorization

[gatewayToken](../README.md#gatewayToken)

### HTTP request headers

 - **Content-Type**: application/json
 - **Accept**: application/json


### HTTP response details
| Status code | Description | Response headers |
|-------------|-------------|------------------|
| **200** | Which sections were applied and which were kept (newer on the gateway). |  -  |
| **400** | An error, in the gateway&#39;s words. |  -  |

[[Back to top]](#) [[Back to API list]](../../README.md#documentation-for-api-endpoints) [[Back to Model list]](../../README.md#documentation-for-models) [[Back to README]](../../README.md)

