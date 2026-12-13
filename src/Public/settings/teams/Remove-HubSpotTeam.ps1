function Remove-HubSpotTeam {
    <#
    .SYNOPSIS
        Deletes a team
    .DESCRIPTION
        Deletes a team. Its members stay in the account.
    .EXAMPLE
        Remove-HubSpotTeam -TeamId 12
    .LINK
        https://developers.hubspot.com/docs/api-reference/latest/account/settings/teams/guide
    #>
    [CmdletBinding(SupportsShouldProcess, ConfirmImpact = 'High')]
    param (
        [Parameter(Mandatory, ValueFromPipelineByPropertyName)]
        [Alias('id')]
        [string]
        #The team's ID
        $TeamId
    )

    process {
        if($PSCmdlet.ShouldProcess("team $TeamId", 'Delete')){
            Invoke-HubSpotRestMethod -Uri "settings/teams/2026-09/$TeamId" -Method Delete
        }
    }
}
