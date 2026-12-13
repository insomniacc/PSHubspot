function Get-HubSpotTeamMember {
    <#
    .SYNOPSIS
        Retrieves the members of a team
    .DESCRIPTION
        Returns a team's members, with whether it is their main (DEFAULT) or an additional (EXTRA) team.
    .OUTPUTS
        PSCustomObject. The members.
    .EXAMPLE
        Get-HubSpotTeamMember -TeamId 12
    .LINK
        https://developers.hubspot.com/docs/api-reference/latest/account/settings/teams/guide
    #>
    [CmdletBinding()]
    param (
        [Parameter(Mandatory, ValueFromPipelineByPropertyName)]
        [Alias('id')]
        [string]
        #The team's ID
        $TeamId
    )

    process {
        Invoke-HubSpotRestMethod -Uri "settings/teams/2026-09/$TeamId/members" -Query @{ limit = 100 } -Paginate
    }
}
