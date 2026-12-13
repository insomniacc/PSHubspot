function Set-HubSpotList {
    <#
    .SYNOPSIS
        Renames a list, changes its filters or moves it to a folder
    .DESCRIPTION
        Updates a list. Each setting is a separate API call: -Name renames the list, -FilterBranch replaces the filters of a DYNAMIC or SNAPSHOT list, -FolderId moves it.
    .OUTPUTS
        PSCustomObject. The updated list, when -Name or -FilterBranch was given.
    .EXAMPLE
        Set-HubSpotList -ListId 12 -Name 'Event attendees 2026'
    .EXAMPLE
        Set-HubSpotList -ListId 12 -FolderId 3
    .LINK
        https://developers.hubspot.com/docs/api-reference/latest/crm/lists/guide
    #>
    [CmdletBinding(SupportsShouldProcess)]
    param (
        [Parameter(Mandatory, ValueFromPipelineByPropertyName)]
        [string]
        #The list's ID
        $ListId,
        [Parameter()]
        [string]
        #The list's new name
        $Name,
        [Parameter()]
        [hashtable]
        #The list's new filters, see New-HubSpotList
        $FilterBranch,
        [Parameter()]
        [switch]
        #Enrolls records that newly match -FilterBranch in workflows that use the list
        $EnrollInWorkflows,
        [Parameter()]
        [string]
        #The ID of the folder to move the list to, 0 is the root folder
        $FolderId
    )

    process {
        if(-not $PSCmdlet.ShouldProcess("list $ListId", 'Update')){ return }
        $List = $null
        if($Name){
            $List = (Invoke-HubSpotRestMethod -Uri "crm/lists/2026-09/$ListId/update-list-name" -Method Put -Query @{ listName = $Name }).updatedList
        }
        if($FilterBranch){
            $List = (Invoke-HubSpotRestMethod -Uri "crm/lists/2026-09/$ListId/update-list-filters" -Method Put -Query @{ enrollObjectsInWorkflows = $EnrollInWorkflows.IsPresent } -Body @{ filterBranch = $FilterBranch }).updatedList
        }
        if($FolderId){
            $null = Invoke-HubSpotRestMethod -Uri 'crm/lists/2026-09/folders/move-list' -Method Put -Body @{ listId = $ListId; newFolderId = $FolderId }
        }
        $List
    }
}
