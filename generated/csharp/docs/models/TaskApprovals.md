# ChatPanel.Sdk.Model.TaskApprovals
Who says yes when the task would commit its person (gateway 0.188.0; events task-approval.js). ask — every commit waits for the person (the default, and what older tasks read as). never — the task commits nothing; a commit is refused and it finishes with what is left to do. auto — the gateway's on-device decide model may say yes, seeing only the person's own words, and only for a form step on a site they named; paying, booking, deleting, signing in, creating an account and posting always ask. trust — approval given once (gateway 0.197.0): every commit, and the task's hand-off to the person's coding agent, goes ahead with no judge; paying, booking, deleting, signing in, creating an account and posting still ask. A task created with no mode takes the person's shared Approvals setting. A client that predates it reads `trust` as `ask`. 

## Properties

Name | Type | Description | Notes
------------ | ------------- | ------------- | -------------

[[Back to Model list]](../../README.md#documentation-for-models) [[Back to API list]](../../README.md#documentation-for-api-endpoints) [[Back to README]](../../README.md)

