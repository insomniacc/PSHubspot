function Search-HubSpotCourse {
    <#
    .SYNOPSIS
        Searches courses in HubSpot
    .DESCRIPTION
        Searches courses with filters, a text query and sorting.
    .NOTES
        Uses Search-HubSpotObject as a template function, with -ObjectType courses.
    .EXAMPLE
        Search-HubSpotCourse -Filter @{ propertyName = 'hs_course_name'; operator = 'HAS_PROPERTY' } -Limit 10
        Returns 10 courses that have a value for hs_course_name
    .LINK
        https://developers.hubspot.com/docs/api-reference/latest/crm/objects/courses/guide
    #>
    [CmdletBinding()]
    param ()
    DynamicParam { Import-HubSpotTemplateParameter Search-HubSpotObject }

    process {
        Search-HubSpotObject -ObjectType 'courses' @PSBoundParameters
    }
}