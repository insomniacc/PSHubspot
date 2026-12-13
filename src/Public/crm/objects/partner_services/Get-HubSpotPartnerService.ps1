function Get-HubSpotPartnerService {
    <#
    .SYNOPSIS
        Retrieves partner services from HubSpot
    .DESCRIPTION
        Gets a record by ID (or by a unique property with -IdProperty), or lists all partner services.
    .NOTES
        Uses Get-HubSpotObject as a template function, with -ObjectType partner_services.
    .EXAMPLE
        Get-HubSpotPartnerService -Limit 10 -Properties hs_name
        Returns 10 partner services with the hs_name property
    .LINK
        https://developers.hubspot.com/docs/api-reference/latest/crm/understanding-the-crm
    #>
    [CmdletBinding(DefaultParameterSetName = 'List')]
    param ()
    DynamicParam { Import-HubSpotTemplateParameter Get-HubSpotObject }

    process {
        Get-HubSpotObject -ObjectType 'partner_services' @PSBoundParameters
    }
}