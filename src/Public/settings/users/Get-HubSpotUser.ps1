function Get-HubSpotUser {
    <#
    .SYNOPSIS
        Retrieves the account's users
    .DESCRIPTION
        Returns the users who can log in to the account, or one user by ID or, with -IdProperty EMAIL, by email address.
        For CRM user records, see Get-HubSpotCrmUser; for record owners, Get-HubSpotOwner.
    .OUTPUTS
        PSCustomObject. Users with id, email, roleIds, seatNames, primaryTeamId and superAdmin.
    .EXAMPLE
        Get-HubSpotUser
    .EXAMPLE
        Get-HubSpotUser -UserId jane@example.com -IdProperty EMAIL
    .LINK
        https://developers.hubspot.com/docs/api-reference/latest/account/settings/user-provisioning/guide
    #>
    [CmdletBinding(DefaultParameterSetName = 'List')]
    param (
        [Parameter(Mandatory, ParameterSetName = 'Id', ValueFromPipelineByPropertyName)]
        [Alias('id')]
        [string]
        #The user's ID, or email address with -IdProperty EMAIL
        $UserId,
        [Parameter(ParameterSetName = 'Id')]
        [ValidateSet('USER_ID', 'EMAIL')]
        [string]
        #What -UserId holds
        $IdProperty,
        [Parameter(ParameterSetName = 'List')]
        [int]
        #The maximum number of users to return
        $Limit = 0
    )

    process {
        if($UserId){
            Invoke-HubSpotRestMethod -Uri "settings/users/2026-09/$([uri]::EscapeDataString($UserId))" -Query @{ idProperty = $IdProperty }
        }else{
            Invoke-HubSpotRestMethod -Uri 'settings/users/2026-09' -Query @{ limit = 100 } -Paginate -Limit $Limit
        }
    }
}
