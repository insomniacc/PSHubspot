function Remove-HubSpotDiscount {
    <#
    .SYNOPSIS
        Archives (deletes) a record in HubSpot discounts
    .DESCRIPTION
        Moves a record to the recycle bin (restorable for 90 days), or permanently deletes it with -GDPR.
    .NOTES
        Uses Remove-HubSpotObject as a template function, with -ObjectType discounts.
    .EXAMPLE
        Remove-HubSpotDiscount -Id 123
    .LINK
        https://developers.hubspot.com/docs/api-reference/latest/crm/objects/discounts/guide
    #>
    [Diagnostics.CodeAnalysis.SuppressMessageAttribute('PSShouldProcess', '')]
    [CmdletBinding(SupportsShouldProcess, ConfirmImpact = 'High', DefaultParameterSetName = 'Archive')]
    param ()
    DynamicParam { Import-HubSpotTemplateParameter Remove-HubSpotObject }

    process {
        Remove-HubSpotObject -ObjectType 'discounts' @PSBoundParameters
    }
}