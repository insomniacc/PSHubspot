function Get-HubSpotPaymentAccount {
    <#
    .SYNOPSIS
        Retrieves the status of the account's HubSpot payments account
    .DESCRIPTION
        Returns the status and general information of the HubSpot payments account.
        HubSpot does not offer the scope of this API publicly, so it fails with MISSING_SCOPES unless HubSpot has granted it.
    .OUTPUTS
        PSCustomObject. The payments account's status and information.
    .EXAMPLE
        Get-HubSpotPaymentAccount
    .LINK
        https://developers.hubspot.com/docs/api-reference/latest/revenue/payment-accounts/get-payment-account
    #>
    [CmdletBinding()]
    param ()

    Invoke-HubSpotRestMethod -Uri 'commerce/payment-accounts/2026-09/status'
}
