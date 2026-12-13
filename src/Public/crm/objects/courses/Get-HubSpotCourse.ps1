function Get-HubSpotCourse {
    <#
    .SYNOPSIS
        Retrieves courses from HubSpot
    .DESCRIPTION
        Gets a record by ID (or by a unique property with -IdProperty), or lists all courses.
    .NOTES
        Uses Get-HubSpotObject as a template function, with -ObjectType courses.
    .EXAMPLE
        Get-HubSpotCourse -Limit 10 -Properties hs_course_name
        Returns 10 courses with the hs_course_name property
    .LINK
        https://developers.hubspot.com/docs/api-reference/latest/crm/objects/courses/guide
    #>
    [CmdletBinding(DefaultParameterSetName = 'List')]
    param ()
    DynamicParam { Import-HubSpotTemplateParameter Get-HubSpotObject }

    process {
        Get-HubSpotObject -ObjectType 'courses' @PSBoundParameters
    }
}