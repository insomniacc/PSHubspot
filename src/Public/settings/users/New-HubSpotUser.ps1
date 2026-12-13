function New-HubSpotUser {
    <#
    .SYNOPSIS
        Adds a user to the account
    .DESCRIPTION
        Creates a user who can log in to the account, optionally with a role, teams and seats, and sends them a welcome email with -SendWelcomeEmail.
    .OUTPUTS
        PSCustomObject. The new user.
    .EXAMPLE
        New-HubSpotUser -Email jane@example.com -FirstName Jane -LastName Doe -PrimaryTeamId 12 -SendWelcomeEmail
    .LINK
        https://developers.hubspot.com/docs/api-reference/latest/account/settings/user-provisioning/guide
    #>
    [CmdletBinding(SupportsShouldProcess)]
    param (
        [Parameter(Mandatory)]
        [string]
        #The user's email address
        $Email,
        [Parameter()]
        [string]
        #The user's first name
        $FirstName,
        [Parameter()]
        [string]
        #The user's last name
        $LastName,
        [Parameter()]
        [string]
        #The ID of the user's role, see Get-HubSpotUserRole
        $RoleId,
        [Parameter()]
        [string]
        #The ID of the user's main team
        $PrimaryTeamId,
        [Parameter()]
        [string[]]
        #The IDs of the user's additional teams
        $SecondaryTeamIds,
        [Parameter()]
        [string[]]
        #The paid seats to give the user, see Get-HubSpotUserSeat
        $SeatNames,
        [Parameter()]
        [switch]
        #Sends the user a welcome email
        $SendWelcomeEmail
    )

    $Body = @{ email = $Email; sendWelcomeEmail = $SendWelcomeEmail.IsPresent }
    foreach($Name in 'FirstName', 'LastName', 'RoleId', 'PrimaryTeamId'){
        if($PSBoundParameters[$Name]){ $Body[$Name.Substring(0, 1).ToLower() + $Name.Substring(1)] = $PSBoundParameters[$Name] }
    }
    if($SecondaryTeamIds){ $Body.secondaryTeamIds = @($SecondaryTeamIds) }
    if($SeatNames){ $Body.seatNames = @($SeatNames) }
    if($PSCmdlet.ShouldProcess($Email, 'Add user')){
        Invoke-HubSpotRestMethod -Uri 'settings/users/2026-09' -Method Post -Body $Body
    }
}
