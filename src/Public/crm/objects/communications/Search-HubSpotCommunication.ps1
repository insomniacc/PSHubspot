function Search-HubSpotCommunication {
    <#
    .SYNOPSIS
        Searches communications (SMS, WhatsApp and LinkedIn messages) in HubSpot
    .DESCRIPTION
        Searches communications (SMS, WhatsApp and LinkedIn messages) with filters, a text query and sorting.
    .NOTES
        Uses Search-HubSpotObject as a template function, with -ObjectType communications.
    .EXAMPLE
        Search-HubSpotCommunication -Filter @{ propertyName = 'hs_communication_body'; operator = 'HAS_PROPERTY' } -Limit 10
        Returns 10 communications (SMS, WhatsApp and LinkedIn messages) that have a value for hs_communication_body
    .LINK
        https://developers.hubspot.com/docs/api-reference/latest/crm/objects/communications/guide
    #>
    [CmdletBinding()]
    param ()
    DynamicParam { Import-HubSpotTemplateParameter Search-HubSpotObject }

    process {
        Search-HubSpotObject -ObjectType 'communications' @PSBoundParameters
    }
}