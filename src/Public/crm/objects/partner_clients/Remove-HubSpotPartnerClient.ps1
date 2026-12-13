function Remove-HubSpotPartnerClient {
    <#
    .SYNOPSIS
        Archives (deletes) a record in HubSpot partner clients
    .DESCRIPTION
        Moves a record to the recycle bin (restorable for 90 days), or permanently deletes it with -GDPR.
    .NOTES
        Uses Remove-HubSpotObject as a template function, with -ObjectType partner_clients.
    .EXAMPLE
        Remove-HubSpotPartnerClient -Id 123
    .LINK
        https://developers.hubspot.com/docs/api-reference/latest/crm/understanding-the-crm
    #>
    [Diagnostics.CodeAnalysis.SuppressMessageAttribute('PSShouldProcess', '')]
    [CmdletBinding(SupportsShouldProcess, ConfirmImpact = 'High', DefaultParameterSetName = 'Archive')]
    param ()
    DynamicParam { Import-HubSpotTemplateParameter Remove-HubSpotObject }

    process {
        Remove-HubSpotObject -ObjectType 'partner_clients' @PSBoundParameters
    }
}