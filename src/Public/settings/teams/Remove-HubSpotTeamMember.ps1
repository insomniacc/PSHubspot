function Remove-HubSpotTeamMember {
    <#
    .SYNOPSIS
        Removes users from a team
    .DESCRIPTION
        Removes users from a team that is their main team, or with -Extra one of their additional teams.
    .EXAMPLE
        Remove-HubSpotTeamMember -TeamId 12 -UserId 123
    .LINK
        https://developers.hubspot.com/docs/api-reference/latest/account/settings/teams/guide
    #>
    [CmdletBinding(SupportsShouldProcess, ConfirmImpact = 'High')]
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
        #Removes users for whom this is an additional team
        $Extra
    )

    process {
        foreach($Id in $UserId){
            if($PSCmdlet.ShouldProcess("team $TeamId", "Remove user $Id")){
                Invoke-HubSpotRestMethod -Uri "settings/teams/2026-09/$TeamId/members/$Id" -Method Delete -Query @{ type = $(if($Extra){ 'EXTRA' }else{ 'DEFAULT' }) }
            }
        }
    }
}
