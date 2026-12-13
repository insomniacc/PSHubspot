function New-HubSpotTeam {
    <#
    .SYNOPSIS
        Creates a team
    .DESCRIPTION
        Creates a team, optionally inside a parent team and with members. A user's main team is their DEFAULT team, other teams they are in are EXTRA teams.
    .OUTPUTS
        PSCustomObject. The new team.
    .EXAMPLE
        New-HubSpotTeam -Name 'EMEA sales' -UserId 123, 456
    .LINK
        https://developers.hubspot.com/docs/api-reference/latest/account/settings/teams/guide
    #>
    [CmdletBinding(SupportsShouldProcess)]
    param (
        [Parameter(Mandatory)]
        [string]
        #The team's name
        $Name,
        [Parameter()]
        [string]
        #The ID of the team it is part of
        $ParentTeamId,
        [Parameter()]
        [string[]]
        #Users for whom this is their main team
        $UserId = @(),
        [Parameter()]
        [string[]]
        #Users for whom this is an additional team
        $ExtraUserId = @()
    )

    $Members = @($UserId | ForEach-Object { @{ userId = $_; type = 'DEFAULT' } }) + @($ExtraUserId | ForEach-Object { @{ userId = $_; type = 'EXTRA' } })
    $Body = @{ name = $Name; members = $Members }
    if($ParentTeamId){ $Body.parentTeamId = $ParentTeamId }
    if($PSCmdlet.ShouldProcess($Name, 'Create team')){
        Invoke-HubSpotRestMethod -Uri 'settings/teams/2026-09' -Method Post -Body $Body
    }
}
