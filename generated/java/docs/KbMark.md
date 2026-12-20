

# KbMark

The documents it is for - `docs`, `urls`, `withTag` - and what is known of them. `null` clears a key.

## Properties

| Name | Type | Description | Notes |
|------------ | ------------- | ------------- | -------------|
|**docs** | **List&lt;String&gt;** |  |  [optional] |
|**urls** | **List&lt;String&gt;** | Every version of what is published there. |  [optional] |
|**withTag** | **String** |  |  [optional] |
|**tags** | **List&lt;String&gt;** |  |  [optional] |
|**addTags** | **List&lt;String&gt;** |  |  [optional] |
|**removeTags** | **List&lt;String&gt;** |  |  [optional] |
|**validFrom** | **LocalDate** |  |  [optional] |
|**validTo** | **LocalDate** |  |  [optional] |
|**basis** | **String** | What the dates rest on. |  [optional] |
|**proposed** | **Boolean** | Published, not adopted: it holds on no day. |  [optional] |
|**excluded** | **Boolean** | Kept, and never read. |  [optional] |
|**official** | **String** | Where the document is published: an http(s) address shown beside its citations, opened at the cited page when it is the PDF. A temporary signed download link is refused. |  [optional] |
|**why** | **String** | Why it is excluded. |  [optional] |
|**guides** | [**List&lt;KbGuideMark&gt;**](KbGuideMark.md) | Pages that say where the rest is, beyond those found; or one found that is none (&#x60;off&#x60;). Replaces what was said before. |  [optional] |



