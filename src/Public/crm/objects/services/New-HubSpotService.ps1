function New-HubSpotService {
    <#
    .SYNOPSIS
        Creates a record in HubSpot services
    .DESCRIPTION
        Creates a record with the given properties, optionally associated with other records.
    .NOTES
        Uses New-HubSpotObject as a template function, with -ObjectType services.
    .EXAMPLE
        New-HubSpotService -Properties @{ hs_name = 'Example' }
    .LINK
        https://developers.hubspot.com/docs/api-reference/latest/crm/objects/services/guide
    #>
    [Diagnostics.CodeAnalysis.SuppressMessageAttribute('PSShouldProcess', '')]
    [CmdletBinding(SupportsShouldProcess)]
    param ()
    DynamicParam { Import-HubSpotTemplateParameter New-HubSpotObject }

    process {
        New-HubSpotObject -ObjectType 'services' @PSBoundParameters
    }
}