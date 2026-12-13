function Remove-HubSpotUser {
    <#
    .SYNOPSIS
        Removes a user from the account
    .DESCRIPTION
        Removes a user, so they can no longer log in to the account.
    .EXAMPLE
        Remove-HubSpotUser -UserId jane@example.com -IdProperty EMAIL
    .LINK
        https://developers.hubspot.com/docs/api-reference/latest/account/settings/user-provisioning/guide
    #>
    [CmdletBinding(SupportsShouldProcess, ConfirmImpact = 'High')]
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
        $IdProperty
    )

    process {
        if($PSCmdlet.ShouldProcess("user $UserId", 'Remove')){
            Invoke-HubSpotRestMethod -Uri "settings/users/2026-09/$([uri]::EscapeDataString($UserId))" -Method Delete -Query @{ idProperty = $IdProperty }
        }
    }
}
