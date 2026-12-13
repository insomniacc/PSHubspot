function New-HubSpotQuote {
    <#
    .SYNOPSIS
        Creates a record in HubSpot quotes
    .DESCRIPTION
        Creates a record with the given properties, optionally associated with other records.
    .NOTES
        Uses New-HubSpotObject as a template function, with -ObjectType quotes.
    .EXAMPLE
        New-HubSpotQuote -Properties @{ hs_title = 'Example' }
    .LINK
        https://developers.hubspot.com/docs/api-reference/latest/crm/objects/quotes/guide
    #>
    [Diagnostics.CodeAnalysis.SuppressMessageAttribute('PSShouldProcess', '')]
    [CmdletBinding(SupportsShouldProcess)]
    param ()
    DynamicParam { Import-HubSpotTemplateParameter New-HubSpotObject }

    process {
        New-HubSpotObject -ObjectType 'quotes' @PSBoundParameters
    }
}