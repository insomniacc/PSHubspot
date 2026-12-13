function Set-HubSpotUser {
    <#
    .SYNOPSIS
        Updates a user
    .DESCRIPTION
        Changes a user's name, role, teams or seats. Only the given settings change.
        HubSpot refuses name changes for users who have not logged in yet or who are users of several accounts.
    .OUTPUTS
        PSCustomObject. The updated user.
    .EXAMPLE
        Set-HubSpotUser -UserId 123 -PrimaryTeamId 12 -SecondaryTeamIds 13, 14
    .EXAMPLE
        Set-HubSpotUser -UserId jane@example.com -IdProperty EMAIL -LastName Smith
    .LINK
        https://developers.hubspot.com/docs/api-reference/latest/account/settings/user-provisioning/guide
    #>
    [CmdletBinding(SupportsShouldProcess)]
    param (
        [Parameter(Mandatory, ValueFromPipelineByPropertyName)]
        [Alias('id')]
        [string]
        #The user's ID, or email address with -IdProperty EMAIL
        $UserId,
        [Parameter()]
        [ValidateSet('USER_ID', 'EMAIL')]
        [string]
        #What -UserId holds
        $IdProperty,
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
        #The ID of the user's role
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
        #The paid seats the user has
        $SeatNames
    )

    process {
        $Body = @{}
        foreach($Name in 'FirstName', 'LastName', 'RoleId', 'PrimaryTeamId'){
            if($PSBoundParameters.ContainsKey($Name)){ $Body[$Name.Substring(0, 1).ToLower() + $Name.Substring(1)] = $PSBoundParameters[$Name] }
        }
        #? HubSpot clears the half of the name that isn't sent
        if($Body.ContainsKey('firstName') -xor $Body.ContainsKey('lastName')){
            $Current = if($IdProperty){ Get-HubSpotUser -UserId $UserId -IdProperty $IdProperty }else{ Get-HubSpotUser -UserId $UserId }
            if($Body.ContainsKey('firstName')){ $Body.lastName = $Current.lastName }else{ $Body.firstName = $Current.firstName }
        }
        if($PSBoundParameters.ContainsKey('SecondaryTeamIds')){ $Body.secondaryTeamIds = @($SecondaryTeamIds) }
        if($PSBoundParameters.ContainsKey('SeatNames')){ $Body.seatNames = @($SeatNames) }
        if($PSCmdlet.ShouldProcess("user $UserId", 'Update')){
            Invoke-HubSpotRestMethod -Uri "settings/users/2026-09/$([uri]::EscapeDataString($UserId))" -Method Put -Query @{ idProperty = $IdProperty } -Body $Body
        }
    }
}
