function Remove-HubSpotLineItem {
    <#
    .SYNOPSIS
        Archives (deletes) a record in HubSpot line items
    .DESCRIPTION
        Moves a record to the recycle bin (restorable for 90 days), or permanently deletes it with -GDPR.
    .NOTES
        Uses Remove-HubSpotObject as a template function, with -ObjectType line_items.
    .EXAMPLE
        Remove-HubSpotLineItem -Id 123
    .LINK
        https://developers.hubspot.com/docs/api-reference/latest/crm/objects/line-items/guide
    #>
    [Diagnostics.CodeAnalysis.SuppressMessageAttribute('PSShouldProcess', '')]
    [CmdletBinding(SupportsShouldProcess, ConfirmImpact = 'High', DefaultParameterSetName = 'Archive')]
    param ()
    DynamicParam { Import-HubSpotTemplateParameter Remove-HubSpotObject }

    process {
        Remove-HubSpotObject -ObjectType 'line_items' @PSBoundParameters
    }
}