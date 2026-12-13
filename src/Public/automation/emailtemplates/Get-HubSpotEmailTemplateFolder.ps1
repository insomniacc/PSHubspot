function Get-HubSpotEmailTemplateFolder {
    <#
    .SYNOPSIS
        Retrieves sales email template folders
    .DESCRIPTION
        Lists the folders sales email templates are kept in. OAuth apps only, like the other email template APIs.
    .OUTPUTS
        PSCustomObject. Folders with id, name, createdAt and updatedAt.
    .EXAMPLE
        Get-HubSpotEmailTemplateFolder
    .LINK
        https://developers.hubspot.com/docs/api-reference/latest/automation/email-templates/retrieve-folders
    #>
    [CmdletBinding()]
    param (
        [int]
        #The maximum number of folders to return
        $Limit = 0
    )

    Invoke-HubSpotRestMethod -Uri 'automation/email-templates/2026-09/folders' -Query @{ limit = 100 } -Paginate -Limit $Limit
}
