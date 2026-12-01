# VoiceEmbed200Response

## Properties

Name | Type | Description | Notes
------------ | ------------- | ------------- | -------------
**Vec** | **[]float32** | Unit length, five decimals. Its length is the model&#39;s (256 for the default). | 
**Seconds** | **float32** | How much audio was embedded. | 
**Model** | **string** | The speaker model that made it — a print from one model does not match another&#39;s. | 

## Methods

### NewVoiceEmbed200Response

`func NewVoiceEmbed200Response(vec []float32, seconds float32, model string, ) *VoiceEmbed200Response`

NewVoiceEmbed200Response instantiates a new VoiceEmbed200Response object
This constructor will assign default values to properties that have it defined,
and makes sure properties required by API are set, but the set of arguments
will change when the set of required properties is changed

### NewVoiceEmbed200ResponseWithDefaults

`func NewVoiceEmbed200ResponseWithDefaults() *VoiceEmbed200Response`

NewVoiceEmbed200ResponseWithDefaults instantiates a new VoiceEmbed200Response object
This constructor will only assign default values to properties that have it defined,
but it doesn't guarantee that properties required by API are set

### GetVec

`func (o *VoiceEmbed200Response) GetVec() []float32`

GetVec returns the Vec field if non-nil, zero value otherwise.

### GetVecOk

`func (o *VoiceEmbed200Response) GetVecOk() (*[]float32, bool)`

GetVecOk returns a tuple with the Vec field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetVec

`func (o *VoiceEmbed200Response) SetVec(v []float32)`

SetVec sets Vec field to given value.


### GetSeconds

`func (o *VoiceEmbed200Response) GetSeconds() float32`

GetSeconds returns the Seconds field if non-nil, zero value otherwise.

### GetSecondsOk

`func (o *VoiceEmbed200Response) GetSecondsOk() (*float32, bool)`

GetSecondsOk returns a tuple with the Seconds field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetSeconds

`func (o *VoiceEmbed200Response) SetSeconds(v float32)`

SetSeconds sets Seconds field to given value.


### GetModel

`func (o *VoiceEmbed200Response) GetModel() string`

GetModel returns the Model field if non-nil, zero value otherwise.

### GetModelOk

`func (o *VoiceEmbed200Response) GetModelOk() (*string, bool)`

GetModelOk returns a tuple with the Model field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetModel

`func (o *VoiceEmbed200Response) SetModel(v string)`

SetModel sets Model field to given value.



[[Back to Model list]](../README.md#documentation-for-models) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to README]](../README.md)


