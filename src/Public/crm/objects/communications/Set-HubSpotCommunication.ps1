function Set-HubSpotCommunication {
    <#
    .SYNOPSIS
        Updates a record in HubSpot communications (SMS, WhatsApp and LinkedIn messages)
    .DESCRIPTION
        Updates the given properties of a record, found by ID or by a unique property with -IdProperty.
    .NOTES
        Uses Set-HubSpotObject as a template function, with -ObjectType communications.
    .EXAMPLE
        Set-HubSpotCommunication -Id 123 -Properties @{ hs_communication_body = 'Example' }
    .LINK
        https://developers.hubspot.com/docs/api-reference/latest/crm/objects/communications/guide
    #>
    [Diagnostics.CodeAnalysis.SuppressMessageAttribute('PSShouldProcess', '')]
    [CmdletBinding(SupportsShouldProcess)]
    param ()
    DynamicParam { Import-HubSpotTemplateParameter Set-HubSpotObject }

    process {
        Set-HubSpotObject -ObjectType 'communications' @PSBoundParameters
    }
}