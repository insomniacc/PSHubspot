function Get-HubSpotProject {
    <#
    .SYNOPSIS
        Retrieves projects from HubSpot
    .DESCRIPTION
        Gets a record by ID (or by a unique property with -IdProperty), or lists all projects.
    .NOTES
        Uses Get-HubSpotObject as a template function, with -ObjectType projects.
    .EXAMPLE
        Get-HubSpotProject -Limit 10 -Properties hs_name
        Returns 10 projects with the hs_name property
    .LINK
        https://developers.hubspot.com/docs/api-reference/latest/crm/objects/projects/guide
    #>
    [CmdletBinding(DefaultParameterSetName = 'List')]
    param ()
    DynamicParam { Import-HubSpotTemplateParameter Get-HubSpotObject }

    process {
        Get-HubSpotObject -ObjectType 'projects' @PSBoundParameters
    }
}