function Remove-HubSpotListConversion {
    <#
    .SYNOPSIS
        Cancels a list's scheduled conversion to a static list
    .DESCRIPTION
        Removes the scheduled conversion set with Set-HubSpotListConversion.
    .EXAMPLE
        Remove-HubSpotListConversion -ListId 12
    .LINK
        https://developers.hubspot.com/docs/api-reference/latest/crm/lists/guide
    #>
    [CmdletBinding(SupportsShouldProcess)]
    param (
        [Parameter(Mandatory, ValueFromPipelineByPropertyName)]
        [string]
        #The list's ID
        $ListId
    )

    process {
        if($PSCmdlet.ShouldProcess("list $ListId", 'Cancel scheduled conversion')){
            Invoke-HubSpotRestMethod -Uri "crm/lists/2026-09/$ListId/schedule-conversion" -Method Delete
        }
    }
}
