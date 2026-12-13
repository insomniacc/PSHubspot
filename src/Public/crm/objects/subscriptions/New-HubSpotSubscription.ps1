function New-HubSpotSubscription {
    <#
    .SYNOPSIS
        Creates a record in HubSpot commerce subscriptions
    .DESCRIPTION
        Creates a record with the given properties, optionally associated with other records.
    .NOTES
        Uses New-HubSpotObject as a template function, with -ObjectType subscriptions.
    .EXAMPLE
        New-HubSpotSubscription -Properties @{ hs_name = 'Example' }
    .LINK
        https://developers.hubspot.com/docs/api-reference/latest/crm/objects/commerce-subscriptions/guide
    #>
    [Diagnostics.CodeAnalysis.SuppressMessageAttribute('PSShouldProcess', '')]
    [CmdletBinding(SupportsShouldProcess)]
    param ()
    DynamicParam { Import-HubSpotTemplateParameter New-HubSpotObject }

    process {
        New-HubSpotObject -ObjectType 'subscriptions' @PSBoundParameters
    }
}