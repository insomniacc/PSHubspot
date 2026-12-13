function Get-HubSpotWorkflowAction {
    <#
    .SYNOPSIS
        Retrieves an app's custom workflow actions
    .DESCRIPTION
        Lists the custom workflow action definitions of an app, or returns one. -RequiresObject returns whether the action needs an enrolled record.
        Uses the developer API key (see Set-HubSpotAuth -DeveloperApiKey).
    .OUTPUTS
        PSCustomObject. Definitions with id, actionUrl, published, objectTypes, inputFields, outputFields, labels and functions.
    .EXAMPLE
        Get-HubSpotWorkflowAction -AppId 123456
    .LINK
        https://developers.hubspot.com/docs/api-reference/latest/automation/workflow-actions/custom-action-guide
    .LINK
        https://developers.hubspot.com/docs/api-reference/latest/automation/workflow-actions/definitions/get-action-definitions
    #>
    [CmdletBinding(DefaultParameterSetName = 'List')]
    param (
        [Parameter(Mandatory, Position = 0)]
        [string]
        #The app's ID
        $AppId,
        [Parameter(Mandatory, Position = 1, ParameterSetName = 'Id', ValueFromPipelineByPropertyName)]
        [Parameter(Mandatory, Position = 1, ParameterSetName = 'RequiresObject', ValueFromPipelineByPropertyName)]
        [Alias('id')]
        [string]
        #The definition's ID
        $DefinitionId,
        [Parameter(Mandatory, ParameterSetName = 'RequiresObject')]
        [switch]
        #Returns whether the action needs an enrolled record
        $RequiresObject,
        [Parameter(ParameterSetName = 'List')]
        [Parameter(ParameterSetName = 'Id')]
        [switch]
        #Returns archived definitions
        $Archived,
        [Parameter(ParameterSetName = 'List')]
        [int]
        #The maximum number of definitions to return
        $Limit = 0
    )

    process {
        # shortcut: the documented automation/actions/2026-09 path returns 404 (December 2026), switch to it once it works
        $Uri = "automation/v4/actions/$AppId"
        if($RequiresObject){
            Invoke-HubSpotRestMethod -Uri "$Uri/$DefinitionId/requires-object" -UseDeveloperApiKey
        }elseif($DefinitionId){
            Invoke-HubSpotRestMethod -Uri "$Uri/$DefinitionId" -Query @{ archived = [bool]$Archived } -UseDeveloperApiKey
        }else{
            Invoke-HubSpotRestMethod -Uri $Uri -Query @{ archived = [bool]$Archived; limit = 100 } -Paginate -Limit $Limit -UseDeveloperApiKey
        }
    }
}
