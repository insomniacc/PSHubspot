function Set-HubSpotQuote {
    <#
    .SYNOPSIS
        Updates a record in HubSpot quotes
    .DESCRIPTION
        Updates the given properties of a record, found by ID or by a unique property with -IdProperty.
    .NOTES
        Uses Set-HubSpotObject as a template function, with -ObjectType quotes.
    .EXAMPLE
        Set-HubSpotQuote -Id 123 -Properties @{ hs_title = 'Example' }
    .LINK
        https://developers.hubspot.com/docs/api-reference/latest/crm/objects/quotes/guide
    #>
    [Diagnostics.CodeAnalysis.SuppressMessageAttribute('PSShouldProcess', '')]
    [CmdletBinding(SupportsShouldProcess)]
    param ()
    DynamicParam { Import-HubSpotTemplateParameter Set-HubSpotObject }

    process {
        Set-HubSpotObject -ObjectType 'quotes' @PSBoundParameters
    }
}