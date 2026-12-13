function Add-HubSpotTeamMember {
    <#
    .SYNOPSIS
        Adds users to a team
    .DESCRIPTION
        Adds users to a team, in one call for everything piped in: as their main team, or with -Extra as an additional team.
    .OUTPUTS
        PSCustomObject. The new members.
    .EXAMPLE
        Add-HubSpotTeamMember -TeamId 12 -UserId 123, 456
    .EXAMPLE
        Get-HubSpotUser | Where-Object email -like '*@emea.example.com' | Add-HubSpotTeamMember -TeamId 12 -Extra
    .LINK
        https://developers.hubspot.com/docs/api-reference/latest/account/settings/teams/guide
    #>
    [CmdletBinding(SupportsShouldProcess)]
    param (
        [Parameter(Mandatory)]
        [string]
        #The team's ID
        $TeamId,
        [Parameter(Mandatory, ValueFromPipelineByPropertyName)]
        [Alias('id')]
        [string[]]
        #The users' IDs
        $UserId,
        [Parameter()]
        [switch]
        #Adds the team as an additional team rather than the users' main team
        $Extra
    )

    begin {
        $Inputs = [System.Collections.Generic.List[hashtable]]::new()
    }

    process {
        $UserId | ForEach-Object { $Inputs.Add(@{ userId = $_; type = $(if($Extra){ 'EXTRA' }else{ 'DEFAULT' }) }) }
    }

    end {
        if($Inputs.Count -and $PSCmdlet.ShouldProcess("team $TeamId", "Add $($Inputs.Count) users")){
            (Invoke-HubSpotRestMethod -Uri "settings/teams/2026-09/$TeamId/members/batch" -Method Post -Body @{ inputs = $Inputs.ToArray() }).results
        }
    }
}
