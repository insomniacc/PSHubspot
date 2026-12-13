function Remove-HubSpotWorkflowAction {
    <#
    .SYNOPSIS
        Deletes a custom workflow action
    .DESCRIPTION
        Deletes an app's custom workflow action definition.
        Uses the developer API key (see Set-HubSpotAuth -DeveloperApiKey).
    .OUTPUTS
        None.
    .EXAMPLE
        Get-HubSpotWorkflowAction -AppId 123456 | Where-Object { -not $_.published } | Remove-HubSpotWorkflowAction -AppId 123456
    .LINK
        https://developers.hubspot.com/docs/api-reference/latest/automation/workflow-actions/definitions/delete-action-definition
    #>
    [CmdletBinding(SupportsShouldProcess, ConfirmImpact = 'High')]
    param (
        [Parameter(Mandatory, Position = 0)]
        [string]
        #The app's ID
        $AppId,
        [Parameter(Mandatory, Position = 1, ValueFromPipelineByPropertyName)]
        [Alias('id')]
        [string]
        #The definition's ID
        $DefinitionId
    )

    process {
        if($PSCmdlet.ShouldProcess("workflow action $DefinitionId", 'Delete')){
            # shortcut: the documented automation/actions/2026-09 path returns 404 (December 2026), switch to it once it works
            Invoke-HubSpotRestMethod -Uri "automation/v4/actions/$AppId/$DefinitionId" -Method Delete -UseDeveloperApiKey
        }
    }
}
