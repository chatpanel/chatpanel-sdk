

# KbGuide

Pages of a document that say where the rest is.

## Properties

| Name | Type | Description | Notes |
|------------ | ------------- | ------------- | -------------|
|**kind** | [**KindEnum**](#KindEnum) |  |  |
|**title** | **String** |  |  |
|**pages** | **String** | &#x60;161-181&#x60;. |  |
|**entries** | **Integer** |  |  |
|**points** | **Integer** | How many of its entries are in the document. |  |
|**by** | [**ByEnum**](#ByEnum) |  |  |
|**false** | **Boolean** | Found, and left out by a person. |  [optional] |
|**sample** | **List&lt;String&gt;** |  |  [optional] |



## Enum: KindEnum

| Name | Value |
|---- | -----|
| CONTENTS | &quot;contents&quot; |
| REFERENCES | &quot;references&quot; |



## Enum: ByEnum

| Name | Value |
|---- | -----|
| FOUND | &quot;found&quot; |
| PERSON | &quot;person&quot; |



