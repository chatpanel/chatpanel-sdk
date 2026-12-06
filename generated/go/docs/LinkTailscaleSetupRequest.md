# LinkTailscaleSetupRequest

## Properties

Name | Type | Description | Notes
------------ | ------------- | ------------- | -------------
**Action** | **string** |  | 
**Fallback** | Pointer to **bool** | Keep ChatPanel Link as the phones&#39; fallback (default true). | [optional] 

## Methods

### NewLinkTailscaleSetupRequest

`func NewLinkTailscaleSetupRequest(action string, ) *LinkTailscaleSetupRequest`

NewLinkTailscaleSetupRequest instantiates a new LinkTailscaleSetupRequest object
This constructor will assign default values to properties that have it defined,
and makes sure properties required by API are set, but the set of arguments
will change when the set of required properties is changed

### NewLinkTailscaleSetupRequestWithDefaults

`func NewLinkTailscaleSetupRequestWithDefaults() *LinkTailscaleSetupRequest`

NewLinkTailscaleSetupRequestWithDefaults instantiates a new LinkTailscaleSetupRequest object
This constructor will only assign default values to properties that have it defined,
but it doesn't guarantee that properties required by API are set

### GetAction

`func (o *LinkTailscaleSetupRequest) GetAction() string`

GetAction returns the Action field if non-nil, zero value otherwise.

### GetActionOk

`func (o *LinkTailscaleSetupRequest) GetActionOk() (*string, bool)`

GetActionOk returns a tuple with the Action field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetAction

`func (o *LinkTailscaleSetupRequest) SetAction(v string)`

SetAction sets Action field to given value.


### GetFallback

`func (o *LinkTailscaleSetupRequest) GetFallback() bool`

GetFallback returns the Fallback field if non-nil, zero value otherwise.

### GetFallbackOk

`func (o *LinkTailscaleSetupRequest) GetFallbackOk() (*bool, bool)`

GetFallbackOk returns a tuple with the Fallback field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetFallback

`func (o *LinkTailscaleSetupRequest) SetFallback(v bool)`

SetFallback sets Fallback field to given value.

### HasFallback

`func (o *LinkTailscaleSetupRequest) HasFallback() bool`

HasFallback returns a boolean if a field has been set.


[[Back to Model list]](../README.md#documentation-for-models) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to README]](../README.md)


