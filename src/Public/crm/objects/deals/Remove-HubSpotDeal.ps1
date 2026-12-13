function Remove-HubSpotDeal {
    <#
    .SYNOPSIS
        Archives (deletes) a record in HubSpot deals
    .DESCRIPTION
        Moves a record to the recycle bin (restorable for 90 days), or permanently deletes it with -GDPR.
    .NOTES
        Uses Remove-HubSpotObject as a template function, with -ObjectType deals.
    .EXAMPLE
        Remove-HubSpotDeal -Id 123
    .LINK
        https://developers.hubspot.com/docs/api-reference/latest/crm/objects/deals/guide
    #>
    [Diagnostics.CodeAnalysis.SuppressMessageAttribute('PSShouldProcess', '')]
    [CmdletBinding(SupportsShouldProcess, ConfirmImpact = 'High', DefaultParameterSetName = 'Archive')]
    param ()
    DynamicParam { Import-HubSpotTemplateParameter Remove-HubSpotObject }

    process {
        Remove-HubSpotObject -ObjectType 'deals' @PSBoundParameters
    }
}