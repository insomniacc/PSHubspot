function New-HubSpotContract {
    <#
    .SYNOPSIS
        Creates a record in HubSpot contracts
    .DESCRIPTION
        Creates a record with the given properties, optionally associated with other records.
    .NOTES
        Uses New-HubSpotObject as a template function, with -ObjectType contracts.
    .EXAMPLE
        New-HubSpotContract -Properties @{ hs_name = 'Example' }
    .LINK
        https://developers.hubspot.com/docs/api-reference/latest/crm/objects/contracts/guide
    #>
    [Diagnostics.CodeAnalysis.SuppressMessageAttribute('PSShouldProcess', '')]
    [CmdletBinding(SupportsShouldProcess)]
    param ()
    DynamicParam { Import-HubSpotTemplateParameter New-HubSpotObject }

    process {
        New-HubSpotObject -ObjectType 'contracts' @PSBoundParameters
    }
}