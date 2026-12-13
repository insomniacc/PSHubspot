function Get-HubSpotCompany {
    <#
    .SYNOPSIS
        Retrieves companies from HubSpot
    .DESCRIPTION
        Gets a record by ID (or by a unique property with -IdProperty), or lists all companies.
    .NOTES
        Uses Get-HubSpotObject as a template function, with -ObjectType companies.
    .EXAMPLE
        Get-HubSpotCompany -Limit 10 -Properties name
        Returns 10 companies with the name property
    .LINK
        https://developers.hubspot.com/docs/api-reference/latest/crm/objects/companies/guide
    #>
    [CmdletBinding(DefaultParameterSetName = 'List')]
    param ()
    DynamicParam { Import-HubSpotTemplateParameter Get-HubSpotObject }

    process {
        Get-HubSpotObject -ObjectType 'companies' @PSBoundParameters
    }
}