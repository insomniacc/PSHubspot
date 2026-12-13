function New-HubSpotCommunication {
    <#
    .SYNOPSIS
        Creates a record in HubSpot communications (SMS, WhatsApp and LinkedIn messages)
    .DESCRIPTION
        Creates a record with the given properties, optionally associated with other records.
    .NOTES
        Uses New-HubSpotObject as a template function, with -ObjectType communications.
    .EXAMPLE
        New-HubSpotCommunication -Properties @{ hs_communication_body = 'Example' }
    .LINK
        https://developers.hubspot.com/docs/api-reference/latest/crm/objects/communications/guide
    #>
    [Diagnostics.CodeAnalysis.SuppressMessageAttribute('PSShouldProcess', '')]
    [CmdletBinding(SupportsShouldProcess)]
    param ()
    DynamicParam { Import-HubSpotTemplateParameter New-HubSpotObject }

    process {
        New-HubSpotObject -ObjectType 'communications' @PSBoundParameters
    }
}