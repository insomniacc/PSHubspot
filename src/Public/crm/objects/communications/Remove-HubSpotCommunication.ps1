function Remove-HubSpotCommunication {
    <#
    .SYNOPSIS
        Archives (deletes) a record in HubSpot communications (SMS, WhatsApp and LinkedIn messages)
    .DESCRIPTION
        Moves a record to the recycle bin (restorable for 90 days), or permanently deletes it with -GDPR.
    .NOTES
        Uses Remove-HubSpotObject as a template function, with -ObjectType communications.
    .EXAMPLE
        Remove-HubSpotCommunication -Id 123
    .LINK
        https://developers.hubspot.com/docs/api-reference/latest/crm/objects/communications/guide
    #>
    [Diagnostics.CodeAnalysis.SuppressMessageAttribute('PSShouldProcess', '')]
    [CmdletBinding(SupportsShouldProcess, ConfirmImpact = 'High', DefaultParameterSetName = 'Archive')]
    param ()
    DynamicParam { Import-HubSpotTemplateParameter Remove-HubSpotObject }

    process {
        Remove-HubSpotObject -ObjectType 'communications' @PSBoundParameters
    }
}