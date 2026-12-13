function Get-HubSpotCommunication {
    <#
    .SYNOPSIS
        Retrieves communications (SMS, WhatsApp and LinkedIn messages) from HubSpot
    .DESCRIPTION
        Gets a record by ID (or by a unique property with -IdProperty), or lists all communications (SMS, WhatsApp and LinkedIn messages).
    .NOTES
        Uses Get-HubSpotObject as a template function, with -ObjectType communications.
    .EXAMPLE
        Get-HubSpotCommunication -Limit 10 -Properties hs_communication_body
        Returns 10 communications (SMS, WhatsApp and LinkedIn messages) with the hs_communication_body property
    .LINK
        https://developers.hubspot.com/docs/api-reference/latest/crm/objects/communications/guide
    #>
    [CmdletBinding(DefaultParameterSetName = 'List')]
    param ()
    DynamicParam { Import-HubSpotTemplateParameter Get-HubSpotObject }

    process {
        Get-HubSpotObject -ObjectType 'communications' @PSBoundParameters
    }
}