function New-HubSpotProject {
    <#
    .SYNOPSIS
        Creates a record in HubSpot projects
    .DESCRIPTION
        Creates a record with the given properties, optionally associated with other records.
    .NOTES
        Uses New-HubSpotObject as a template function, with -ObjectType projects.
    .EXAMPLE
        New-HubSpotProject -Properties @{ hs_name = 'Example' }
    .LINK
        https://developers.hubspot.com/docs/api-reference/latest/crm/objects/projects/guide
    #>
    [Diagnostics.CodeAnalysis.SuppressMessageAttribute('PSShouldProcess', '')]
    [CmdletBinding(SupportsShouldProcess)]
    param ()
    DynamicParam { Import-HubSpotTemplateParameter New-HubSpotObject }

    process {
        New-HubSpotObject -ObjectType 'projects' @PSBoundParameters
    }
}