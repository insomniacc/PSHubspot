function Set-HubSpotSubscription {
    <#
    .SYNOPSIS
        Updates a record in HubSpot commerce subscriptions
    .DESCRIPTION
        Updates the given properties of a record, found by ID or by a unique property with -IdProperty.
    .NOTES
        Uses Set-HubSpotObject as a template function, with -ObjectType subscriptions.
    .EXAMPLE
        Set-HubSpotSubscription -Id 123 -Properties @{ hs_name = 'Example' }
    .LINK
        https://developers.hubspot.com/docs/api-reference/latest/crm/objects/commerce-subscriptions/guide
    #>
    [Diagnostics.CodeAnalysis.SuppressMessageAttribute('PSShouldProcess', '')]
    [CmdletBinding(SupportsShouldProcess)]
    param ()
    DynamicParam { Import-HubSpotTemplateParameter Set-HubSpotObject }

    process {
        Set-HubSpotObject -ObjectType 'subscriptions' @PSBoundParameters
    }
}