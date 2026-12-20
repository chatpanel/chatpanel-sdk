# KbPolicyResponse

## Properties

Name | Type | Description | Notes
------------ | ------------- | ------------- | -------------
**Policy** | [**NullableKbPolicy**](KbPolicy.md) |  | 

## Methods

### NewKbPolicyResponse

`func NewKbPolicyResponse(policy NullableKbPolicy, ) *KbPolicyResponse`

NewKbPolicyResponse instantiates a new KbPolicyResponse object
This constructor will assign default values to properties that have it defined,
and makes sure properties required by API are set, but the set of arguments
will change when the set of required properties is changed

### NewKbPolicyResponseWithDefaults

`func NewKbPolicyResponseWithDefaults() *KbPolicyResponse`

NewKbPolicyResponseWithDefaults instantiates a new KbPolicyResponse object
This constructor will only assign default values to properties that have it defined,
but it doesn't guarantee that properties required by API are set

### GetPolicy

`func (o *KbPolicyResponse) GetPolicy() KbPolicy`

GetPolicy returns the Policy field if non-nil, zero value otherwise.

### GetPolicyOk

`func (o *KbPolicyResponse) GetPolicyOk() (*KbPolicy, bool)`

GetPolicyOk returns a tuple with the Policy field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetPolicy

`func (o *KbPolicyResponse) SetPolicy(v KbPolicy)`

SetPolicy sets Policy field to given value.


### SetPolicyNil

`func (o *KbPolicyResponse) SetPolicyNil(b bool)`

 SetPolicyNil sets the value for Policy to be an explicit nil

### UnsetPolicy
`func (o *KbPolicyResponse) UnsetPolicy()`

UnsetPolicy ensures that no value is present for Policy, not even an explicit nil

[[Back to Model list]](../README.md#documentation-for-models) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to README]](../README.md)


