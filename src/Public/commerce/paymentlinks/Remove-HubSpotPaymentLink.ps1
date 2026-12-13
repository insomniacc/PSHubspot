function Remove-HubSpotPaymentLink {
    <#
    .SYNOPSIS
        Deletes a payment link
    .DESCRIPTION
        Deletes a payment link, deleted payment links are returned by Get-HubSpotPaymentLink -Archived.
    .EXAMPLE
        Remove-HubSpotPaymentLink -Id 123456789
    .LINK
        https://developers.hubspot.com/docs/api-reference/latest/revenue/payment-links/delete-payment-link
    #>
    [CmdletBinding(SupportsShouldProcess, ConfirmImpact = 'High')]
    param (
        [Parameter(Mandatory, Position = 0, ValueFromPipelineByPropertyName)]
        [string]
        #The payment link ID
        $Id
    )

    process {
        if($PSCmdlet.ShouldProcess("payment link $Id", 'Delete')){
            Invoke-HubSpotRestMethod -Uri "commerce/payment-links/2026-09/payment-links/$Id" -Method Delete
        }
    }
}
