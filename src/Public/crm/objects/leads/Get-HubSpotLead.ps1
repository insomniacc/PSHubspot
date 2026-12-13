function Get-HubSpotLead {
    <#
    .SYNOPSIS
        Retrieves leads from HubSpot
    .DESCRIPTION
        Gets a record by ID (or by a unique property with -IdProperty), or lists all leads.
    .NOTES
        Uses Get-HubSpotObject as a template function, with -ObjectType leads.
    .EXAMPLE
        Get-HubSpotLead -Limit 10 -Properties hs_lead_name
        Returns 10 leads with the hs_lead_name property
    .LINK
        https://developers.hubspot.com/docs/api-reference/latest/crm/objects/leads/guide
    #>
    [CmdletBinding(DefaultParameterSetName = 'List')]
    param ()
    DynamicParam { Import-HubSpotTemplateParameter Get-HubSpotObject }

    process {
        Get-HubSpotObject -ObjectType 'leads' @PSBoundParameters
    }
}