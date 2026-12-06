# LinkTailscaleSetup200Response

## Properties

Name | Type | Description | Notes
------------ | ------------- | ------------- | -------------
**enabled** | **bool** |  |
**route** | **string** |  | [optional]
**relay** | **string** |  | [optional]
**tunnel** | **string** |  | [optional]
**problem** | **string** |  | [optional]
**routes** | **array<string,mixed>[]** |  | [optional]
**setup** | **array<string,mixed>** |  | [optional]
**devices** | [**\ChatPanelSdk\Model\LinkDevice[]**](LinkDevice.md) |  |
**pairing** | **array<string,mixed>** | A phone code waiting to be scanned. | [optional]
**partner_pairing** | **array<string,mixed>** | A partner code waiting to be used. | [optional]
**agent_sessions** | **bool** |  | [optional]
**tailscale** | [**\ChatPanelSdk\Model\TailscaleState**](TailscaleState.md) |  | [optional]

[[Back to Model list]](../../README.md#models) [[Back to API list]](../../README.md#endpoints) [[Back to README]](../../README.md)
