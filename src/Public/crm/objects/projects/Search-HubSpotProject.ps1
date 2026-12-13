function Search-HubSpotProject {
    <#
    .SYNOPSIS
        Searches projects in HubSpot
    .DESCRIPTION
        Searches projects with filters, a text query and sorting.
    .NOTES
        Uses Search-HubSpotObject as a template function, with -ObjectType projects.
    .EXAMPLE
        Search-HubSpotProject -Filter @{ propertyName = 'hs_name'; operator = 'HAS_PROPERTY' } -Limit 10
        Returns 10 projects that have a value for hs_name
    .LINK
        https://developers.hubspot.com/docs/api-reference/latest/crm/objects/projects/guide
    #>
    [CmdletBinding()]
    param ()
    DynamicParam { Import-HubSpotTemplateParameter Search-HubSpotObject }

    process {
        Search-HubSpotObject -ObjectType 'projects' @PSBoundParameters
    }
}