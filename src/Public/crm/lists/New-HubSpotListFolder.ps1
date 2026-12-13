function New-HubSpotListFolder {
    <#
    .SYNOPSIS
        Creates a list folder
    .DESCRIPTION
        Creates a folder for lists, in the root folder or in -ParentFolderId.
    .OUTPUTS
        PSCustomObject. The new folder.
    .EXAMPLE
        New-HubSpotListFolder -Name 'Events'
    .LINK
        https://developers.hubspot.com/docs/api-reference/latest/crm/lists/guide
    #>
    [CmdletBinding(SupportsShouldProcess)]
    param (
        [Parameter(Mandatory)]
        [string]
        #The folder's name
        $Name,
        [Parameter()]
        [string]
        #The ID of the folder to create it in, by default the root folder
        $ParentFolderId
    )

    if($PSCmdlet.ShouldProcess($Name, 'Create list folder')){
        $Body = @{ name = $Name }
        if($ParentFolderId){ $Body.parentFolderId = $ParentFolderId }
        (Invoke-HubSpotRestMethod -Uri 'crm/lists/2026-09/folders' -Method Post -Body $Body).folder
    }
}
