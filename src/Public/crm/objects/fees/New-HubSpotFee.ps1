function New-HubSpotFee {
    <#
    .SYNOPSIS
        Creates a record in HubSpot fees
    .DESCRIPTION
        Creates a record with the given properties, optionally associated with other records.
    .NOTES
        Uses New-HubSpotObject as a template function, with -ObjectType fees.
    .EXAMPLE
        New-HubSpotFee -Properties @{ hs_label = 'Example' }
    .LINK
        https://developers.hubspot.com/docs/api-reference/latest/crm/objects/fees/guide
    #>
    [Diagnostics.CodeAnalysis.SuppressMessageAttribute('PSShouldProcess', '')]
    [CmdletBinding(SupportsShouldProcess)]
    param ()
    DynamicParam { Import-HubSpotTemplateParameter New-HubSpotObject }

    process {
        New-HubSpotObject -ObjectType 'fees' @PSBoundParameters
    }
}