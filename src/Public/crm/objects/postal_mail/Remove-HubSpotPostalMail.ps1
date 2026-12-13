function Remove-HubSpotPostalMail {
    <#
    .SYNOPSIS
        Archives (deletes) a record in HubSpot postal mail engagements
    .DESCRIPTION
        Moves a record to the recycle bin (restorable for 90 days), or permanently deletes it with -GDPR.
    .NOTES
        Uses Remove-HubSpotObject as a template function, with -ObjectType postal_mail.
    .EXAMPLE
        Remove-HubSpotPostalMail -Id 123
    .LINK
        https://developers.hubspot.com/docs/api-reference/latest/crm/activities/postal-mail/guide
    #>
    [Diagnostics.CodeAnalysis.SuppressMessageAttribute('PSShouldProcess', '')]
    [CmdletBinding(SupportsShouldProcess, ConfirmImpact = 'High', DefaultParameterSetName = 'Archive')]
    param ()
    DynamicParam { Import-HubSpotTemplateParameter Remove-HubSpotObject }

    process {
        Remove-HubSpotObject -ObjectType 'postal_mail' @PSBoundParameters
    }
}