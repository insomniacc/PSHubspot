function New-HubSpotPartnerService {
    <#
    .SYNOPSIS
        Creates a record in HubSpot partner services
    .DESCRIPTION
        Creates a record with the given properties, optionally associated with other records.
    .NOTES
        Uses New-HubSpotObject as a template function, with -ObjectType partner_services.
    .EXAMPLE
        New-HubSpotPartnerService -Properties @{ hs_name = 'Example' }
    .LINK
        https://developers.hubspot.com/docs/api-reference/latest/crm/understanding-the-crm
    #>
    [Diagnostics.CodeAnalysis.SuppressMessageAttribute('PSShouldProcess', '')]
    [CmdletBinding(SupportsShouldProcess)]
    param ()
    DynamicParam { Import-HubSpotTemplateParameter New-HubSpotObject }

    process {
        New-HubSpotObject -ObjectType 'partner_services' @PSBoundParameters
    }
}