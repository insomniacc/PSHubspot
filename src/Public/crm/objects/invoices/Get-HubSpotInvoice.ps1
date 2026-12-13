function Get-HubSpotInvoice {
    <#
    .SYNOPSIS
        Retrieves invoices from HubSpot
    .DESCRIPTION
        Gets a record by ID (or by a unique property with -IdProperty), or lists all invoices.
    .NOTES
        Uses Get-HubSpotObject as a template function, with -ObjectType invoices.
    .EXAMPLE
        Get-HubSpotInvoice -Limit 10 -Properties hs_currency
        Returns 10 invoices with the hs_currency property
    .LINK
        https://developers.hubspot.com/docs/api-reference/latest/crm/objects/invoices/guide
    #>
    [CmdletBinding(DefaultParameterSetName = 'List')]
    param ()
    DynamicParam { Import-HubSpotTemplateParameter Get-HubSpotObject }

    process {
        Get-HubSpotObject -ObjectType 'invoices' @PSBoundParameters
    }
}