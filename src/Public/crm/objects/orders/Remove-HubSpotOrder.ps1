function Remove-HubSpotOrder {
    <#
    .SYNOPSIS
        Archives (deletes) a record in HubSpot orders
    .DESCRIPTION
        Moves a record to the recycle bin (restorable for 90 days), or permanently deletes it with -GDPR.
    .NOTES
        Uses Remove-HubSpotObject as a template function, with -ObjectType orders.
    .EXAMPLE
        Remove-HubSpotOrder -Id 123
    .LINK
        https://developers.hubspot.com/docs/api-reference/latest/crm/objects/orders/guide
    #>
    [Diagnostics.CodeAnalysis.SuppressMessageAttribute('PSShouldProcess', '')]
    [CmdletBinding(SupportsShouldProcess, ConfirmImpact = 'High', DefaultParameterSetName = 'Archive')]
    param ()
    DynamicParam { Import-HubSpotTemplateParameter Remove-HubSpotObject }

    process {
        Remove-HubSpotObject -ObjectType 'orders' @PSBoundParameters
    }
}