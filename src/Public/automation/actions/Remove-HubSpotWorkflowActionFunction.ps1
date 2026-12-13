function Remove-HubSpotWorkflowActionFunction {
    <#
    .SYNOPSIS
        Deletes a custom workflow action's function
    .DESCRIPTION
        Deletes a function of a custom workflow action, by type (and ID).
        Uses the developer API key (see Set-HubSpotAuth -DeveloperApiKey).
    .OUTPUTS
        None.
    .EXAMPLE
        Remove-HubSpotWorkflowActionFunction -AppId 123456 -DefinitionId 281786260 -FunctionType PRE_ACTION_EXECUTION
    .LINK
        https://developers.hubspot.com/docs/api-reference/latest/automation/workflow-actions/functions/delete-function
    #>
    [CmdletBinding(SupportsShouldProcess, ConfirmImpact = 'High')]
    param (
        [Parameter(Mandatory, Position = 0)]
        [string]
        #The app's ID
        $AppId,
        [Parameter(Mandatory, Position = 1)]
        [string]
        #The definition's ID
        $DefinitionId,
        [Parameter(Mandatory, ValueFromPipelineByPropertyName)]
        [ValidateSet('PRE_ACTION_EXECUTION', 'PRE_FETCH_OPTIONS', 'POST_FETCH_OPTIONS', 'POST_ACTION_EXECUTION')]
        [string]
        #The function's type
        $FunctionType,
        [string]
        #The function's ID: for PRE_FETCH_OPTIONS and POST_FETCH_OPTIONS, the input field's name
        $FunctionId
    )

    process {
        if($PSCmdlet.ShouldProcess("workflow action $DefinitionId", "Delete $FunctionType function")){
            # shortcut: the documented automation/actions/2026-09 path returns 404 (December 2026), switch to it once it works
            Invoke-HubSpotRestMethod -Uri "automation/v4/actions/$AppId/$DefinitionId/functions/$FunctionType$(if($FunctionId){ "/$FunctionId" })" -Method Delete -UseDeveloperApiKey
        }
    }
}
