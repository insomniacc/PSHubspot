function Get-HubSpotListing {
    <#
    .SYNOPSIS
        Retrieves listings from HubSpot
    .DESCRIPTION
        Gets a record by ID (or by a unique property with -IdProperty), or lists all listings.
    .NOTES
        Uses Get-HubSpotObject as a template function, with -ObjectType listings.
    .EXAMPLE
        Get-HubSpotListing -Limit 10 -Properties hs_name
        Returns 10 listings with the hs_name property
    .LINK
        https://developers.hubspot.com/docs/api-reference/latest/crm/objects/listings/guide
    #>
    [CmdletBinding(DefaultParameterSetName = 'List')]
    param ()
    DynamicParam { Import-HubSpotTemplateParameter Get-HubSpotObject }

    process {
        Get-HubSpotObject -ObjectType 'listings' @PSBoundParameters
    }
}