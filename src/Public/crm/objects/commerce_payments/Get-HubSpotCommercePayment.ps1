function Get-HubSpotCommercePayment {
    <#
    .SYNOPSIS
        Retrieves commerce payments from HubSpot
    .DESCRIPTION
        Gets a record by ID (or by a unique property with -IdProperty), or lists all commerce payments.
    .NOTES
        Uses Get-HubSpotObject as a template function, with -ObjectType commerce_payments.
    .EXAMPLE
        Get-HubSpotCommercePayment -Limit 10 -Properties hs_initial_amount
        Returns 10 commerce payments with the hs_initial_amount property
    .LINK
        https://developers.hubspot.com/docs/api-reference/latest/crm/objects/commerce-payments/guide
    #>
    [CmdletBinding(DefaultParameterSetName = 'List')]
    param ()
    DynamicParam { Import-HubSpotTemplateParameter Get-HubSpotObject }

    process {
        Get-HubSpotObject -ObjectType 'commerce_payments' @PSBoundParameters
    }
}