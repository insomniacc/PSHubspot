function Get-HubSpotWorkflowActionRevision {
    <#
    .SYNOPSIS
        Retrieves a custom workflow action's revisions
    .DESCRIPTION
        Lists the revisions of a custom workflow action definition (each change makes one), or returns one revision.
        Uses the developer API key (see Set-HubSpotAuth -DeveloperApiKey).
    .OUTPUTS
        PSCustomObject. Revisions with id, revisionId, createdAt and the definition at that revision.
    .EXAMPLE
        Get-HubSpotWorkflowActionRevision -AppId 123456 -DefinitionId 281786260
    .LINK
        https://developers.hubspot.com/docs/api-reference/latest/automation/workflow-actions/revisions/get-revisions
    #>
    [CmdletBinding()]
    param (
        [Parameter(Mandatory, Position = 0)]
        [string]
        #The app's ID
        $AppId,
        [Parameter(Mandatory, Position = 1, ValueFromPipelineByPropertyName)]
        [Alias('id')]
        [string]
        #The definition's ID
        $DefinitionId,
        [string]
        #The revision's ID, by default all revisions are returned
        $RevisionId,
        [int]
        #The maximum number of revisions to return
        $Limit = 0
    )

    process {
        # shortcut: the documented automation/actions/2026-09 path returns 404 (December 2026), switch to it once it works
        $Uri = "automation/v4/actions/$AppId/$DefinitionId/revisions"
        if($RevisionId){
            Invoke-HubSpotRestMethod -Uri "$Uri/$RevisionId" -UseDeveloperApiKey
        }else{
            Invoke-HubSpotRestMethod -Uri $Uri -Query @{ limit = 100 } -Paginate -Limit $Limit -UseDeveloperApiKey
        }
    }
}
