function Get-HubSpotTeam {
    <#
    .SYNOPSIS
        Retrieves teams
    .DESCRIPTION
        Returns the account's teams, or one team. -IncludeUserIds adds the IDs of their members (from the users API).
    .OUTPUTS
        PSCustomObject. Teams with id, name and parentTeamId, or with -IncludeUserIds: id, name, userIds (members whose main team it is) and secondaryUserIds.
    .EXAMPLE
        Get-HubSpotTeam
    .EXAMPLE
        Get-HubSpotTeam -IncludeUserIds
    .LINK
        https://developers.hubspot.com/docs/api-reference/latest/account/settings/teams/guide
    #>
    [CmdletBinding()]
    param (
        [Parameter(ValueFromPipelineByPropertyName)]
        [Alias('id')]
        [string]
        #The team's ID, by default all teams are returned
        $TeamId,
        [Parameter()]
        [switch]
        #Adds the IDs of each team's members
        $IncludeUserIds
    )

    process {
        if($IncludeUserIds){
            (Invoke-HubSpotRestMethod -Uri 'settings/users/2026-09/teams').results | Where-Object { -not $TeamId -or $_.id -eq $TeamId }
        }elseif($TeamId){
            Invoke-HubSpotRestMethod -Uri "settings/teams/2026-09/$TeamId"
        }else{
            Invoke-HubSpotRestMethod -Uri 'settings/teams/2026-09' -Query @{ limit = 100 } -Paginate
        }
    }
}
