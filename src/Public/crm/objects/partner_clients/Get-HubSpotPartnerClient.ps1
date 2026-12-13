function Get-HubSpotPartnerClient {
    <#
    .SYNOPSIS
        Retrieves partner clients from HubSpot
    .DESCRIPTION
        Gets a record by ID (or by a unique property with -IdProperty), or lists all partner clients.
    .NOTES
        Uses Get-HubSpotObject as a template function, with -ObjectType partner_clients.
    .EXAMPLE
        Get-HubSpotPartnerClient -Limit 10 -Properties hs_name
        Returns 10 partner clients with the hs_name property
    .LINK
        https://developers.hubspot.com/docs/api-reference/latest/crm/understanding-the-crm
    #>
    [CmdletBinding(DefaultParameterSetName = 'List')]
    param ()
    DynamicParam { Import-HubSpotTemplateParameter Get-HubSpotObject }

    process {
        Get-HubSpotObject -ObjectType 'partner_clients' @PSBoundParameters
    }
}