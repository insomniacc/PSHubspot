function Search-HubSpotFee {
    <#
    .SYNOPSIS
        Searches fees in HubSpot
    .DESCRIPTION
        Searches fees with filters, a text query and sorting.
    .NOTES
        Uses Search-HubSpotObject as a template function, with -ObjectType fees.
    .EXAMPLE
        Search-HubSpotFee -Filter @{ propertyName = 'hs_label'; operator = 'HAS_PROPERTY' } -Limit 10
        Returns 10 fees that have a value for hs_label
    .LINK
        https://developers.hubspot.com/docs/api-reference/latest/crm/objects/fees/guide
    #>
    [CmdletBinding()]
    param ()
    DynamicParam { Import-HubSpotTemplateParameter Search-HubSpotObject }

    process {
        Search-HubSpotObject -ObjectType 'fees' @PSBoundParameters
    }
}