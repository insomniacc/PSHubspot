function Set-HubSpotTeam {
    <#
    .SYNOPSIS
        Renames a team or moves it under another team
    .DESCRIPTION
        Updates a team's name or parent team. Use Add-HubSpotTeamMember and Remove-HubSpotTeamMember for its members.
    .OUTPUTS
        PSCustomObject. The updated team.
    .EXAMPLE
        Set-HubSpotTeam -TeamId 12 -Name 'EMEA sales and success'
    .LINK
        https://developers.hubspot.com/docs/api-reference/latest/account/settings/teams/guide
    #>
    [CmdletBinding(SupportsShouldProcess)]
    param (
        [Parameter(Mandatory, ValueFromPipelineByPropertyName)]
        [Alias('id')]
        [string]
        #The team's ID
        $TeamId,
        [Parameter()]
        [string]
        #The team's new name
        $Name,
        [Parameter()]
        [string]
        #The ID of the team it becomes part of
        $ParentTeamId
    )

    process {
        $Body = @{}
        if($Name){ $Body.name = $Name }
        if($ParentTeamId){ $Body.parentTeamId = $ParentTeamId }
        if($PSCmdlet.ShouldProcess("team $TeamId", 'Update')){
            Invoke-HubSpotRestMethod -Uri "settings/teams/2026-09/$TeamId" -Method Patch -Body $Body
        }
    }
}
