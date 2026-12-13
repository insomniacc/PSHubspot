function Get-HubSpotService {
    <#
    .SYNOPSIS
        Retrieves services from HubSpot
    .DESCRIPTION
        Gets a record by ID (or by a unique property with -IdProperty), or lists all services.
    .NOTES
        Uses Get-HubSpotObject as a template function, with -ObjectType services.
    .EXAMPLE
        Get-HubSpotService -Limit 10 -Properties hs_name
        Returns 10 services with the hs_name property
    .LINK
        https://developers.hubspot.com/docs/api-reference/latest/crm/objects/services/guide
    #>
    [CmdletBinding(DefaultParameterSetName = 'List')]
    param ()
    DynamicParam { Import-HubSpotTemplateParameter Get-HubSpotObject }

    process {
        Get-HubSpotObject -ObjectType 'services' @PSBoundParameters
    }
}