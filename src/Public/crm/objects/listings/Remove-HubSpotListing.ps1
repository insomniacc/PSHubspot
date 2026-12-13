function Remove-HubSpotListing {
    <#
    .SYNOPSIS
        Archives (deletes) a record in HubSpot listings
    .DESCRIPTION
        Moves a record to the recycle bin (restorable for 90 days), or permanently deletes it with -GDPR.
    .NOTES
        Uses Remove-HubSpotObject as a template function, with -ObjectType listings.
    .EXAMPLE
        Remove-HubSpotListing -Id 123
    .LINK
        https://developers.hubspot.com/docs/api-reference/latest/crm/objects/listings/guide
    #>
    [Diagnostics.CodeAnalysis.SuppressMessageAttribute('PSShouldProcess', '')]
    [CmdletBinding(SupportsShouldProcess, ConfirmImpact = 'High', DefaultParameterSetName = 'Archive')]
    param ()
    DynamicParam { Import-HubSpotTemplateParameter Remove-HubSpotObject }

    process {
        Remove-HubSpotObject -ObjectType 'listings' @PSBoundParameters
    }
}