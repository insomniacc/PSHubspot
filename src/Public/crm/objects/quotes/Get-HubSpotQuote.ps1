function Get-HubSpotQuote {
    <#
    .SYNOPSIS
        Retrieves quotes from HubSpot
    .DESCRIPTION
        Gets a record by ID (or by a unique property with -IdProperty), or lists all quotes.
    .NOTES
        Uses Get-HubSpotObject as a template function, with -ObjectType quotes.
    .EXAMPLE
        Get-HubSpotQuote -Limit 10 -Properties hs_title
        Returns 10 quotes with the hs_title property
    .LINK
        https://developers.hubspot.com/docs/api-reference/latest/crm/objects/quotes/guide
    #>
    [CmdletBinding(DefaultParameterSetName = 'List')]
    param ()
    DynamicParam { Import-HubSpotTemplateParameter Get-HubSpotObject }

    process {
        Get-HubSpotObject -ObjectType 'quotes' @PSBoundParameters
    }
}