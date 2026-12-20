# ChatPanel.Sdk.Model.KbAddRequest
One source: `name` + `data`, or `path`, or `files`, or `url`, or `text`.

## Properties

Name | Type | Description | Notes
------------ | ------------- | ------------- | -------------
**Name** | **string** | The file name (with &#x60;data&#x60;); the title for &#x60;text&#x60; when none is given. | [optional] 
**Type** | **string** | A type hint (&#x60;pdf&#x60;, &#x60;docx&#x60;); the bytes decide. | [optional] 
**Data** | **byte[]** | The whole file, base64, at most 64 MB decoded. | [optional] 
**Path** | **string** | A file or folder on this machine (token-gated). | [optional] 
**Files** | [**List&lt;KbAddFile&gt;**](KbAddFile.md) | Many files on this machine in one call (token-gated, gateway 0.200.0+): the base is indexed and written once for all of them. One that cannot be read, or that says the same as a document already there, is in &#x60;skipped&#x60; with why. | [optional] 
**Embed** | **bool** | With &#x60;files&#x60;: &#x60;false&#x60; answers once the words are indexed; vectors are made in the background (gateway 0.201.0+). | [optional] [default to true]
**Recursive** | **bool** | With a folder: walk subfolders. | [optional] [default to true]
**Include** | **List&lt;string&gt;** | With a folder: only these extensions (&#x60;*.pdf&#x60;, &#x60;.md&#x60;). | [optional] 
**Url** | **string** | A public http(s) page, read as Markdown; a link to a video, as its transcript. | [optional] 
**Text** | **string** | Plain text or Markdown, up to 4 M characters. | [optional] 
**SourceUrl** | **string** | With &#x60;text&#x60;: the http(s) address it was read from (gateway 0.184.0+). The document opens there, and a transcript read from a video link is kept as that video, cited at its moments. | [optional] 
**WaitMs** | **int** | With a recording: how long the answer may be held before it is 202 (gateway 0.184.0+). Default 5000. | [optional] 
**Title** | **string** |  | [optional] 
**Reach** | **string** | Provenance to record on the document (&#x60;internal&#x60; narrows a turn that uses it). | [optional] 

[[Back to Model list]](../../README.md#documentation-for-models) [[Back to API list]](../../README.md#documentation-for-api-endpoints) [[Back to README]](../../README.md)

