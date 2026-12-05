# KbInstructionsResponse

## Properties

Name | Type | Description | Notes
------------ | ------------- | ------------- | -------------
**Instructions** | [**KbInstructions**](KbInstructions.md) |  | 
**CanInstruct** | Pointer to **bool** | May this caller set them — the gateway&#39;s token, not a team copy. A client draws one box for a person&#39;s own base, the administrator&#39;s read-only beside the person&#39;s own otherwise. | [optional] 

## Methods

### NewKbInstructionsResponse

`func NewKbInstructionsResponse(instructions KbInstructions, ) *KbInstructionsResponse`

NewKbInstructionsResponse instantiates a new KbInstructionsResponse object
This constructor will assign default values to properties that have it defined,
and makes sure properties required by API are set, but the set of arguments
will change when the set of required properties is changed

### NewKbInstructionsResponseWithDefaults

`func NewKbInstructionsResponseWithDefaults() *KbInstructionsResponse`

NewKbInstructionsResponseWithDefaults instantiates a new KbInstructionsResponse object
This constructor will only assign default values to properties that have it defined,
but it doesn't guarantee that properties required by API are set

### GetInstructions

`func (o *KbInstructionsResponse) GetInstructions() KbInstructions`

GetInstructions returns the Instructions field if non-nil, zero value otherwise.

### GetInstructionsOk

`func (o *KbInstructionsResponse) GetInstructionsOk() (*KbInstructions, bool)`

GetInstructionsOk returns a tuple with the Instructions field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetInstructions

`func (o *KbInstructionsResponse) SetInstructions(v KbInstructions)`

SetInstructions sets Instructions field to given value.


### GetCanInstruct

`func (o *KbInstructionsResponse) GetCanInstruct() bool`

GetCanInstruct returns the CanInstruct field if non-nil, zero value otherwise.

### GetCanInstructOk

`func (o *KbInstructionsResponse) GetCanInstructOk() (*bool, bool)`

GetCanInstructOk returns a tuple with the CanInstruct field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetCanInstruct

`func (o *KbInstructionsResponse) SetCanInstruct(v bool)`

SetCanInstruct sets CanInstruct field to given value.

### HasCanInstruct

`func (o *KbInstructionsResponse) HasCanInstruct() bool`

HasCanInstruct returns a boolean if a field has been set.


[[Back to Model list]](../README.md#documentation-for-models) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to README]](../README.md)


