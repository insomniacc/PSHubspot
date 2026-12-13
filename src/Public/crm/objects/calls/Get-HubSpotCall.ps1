function Get-HubSpotCall {
    <#
    .SYNOPSIS
        Retrieves calls from HubSpot
    .DESCRIPTION
        Gets a record by ID (or by a unique property with -IdProperty), or lists all calls.
    .NOTES
        Uses Get-HubSpotObject as a template function, with -ObjectType calls.
    .EXAMPLE
        Get-HubSpotCall -Limit 10 -Properties hs_call_title
        Returns 10 calls with the hs_call_title property
    .LINK
        https://developers.hubspot.com/docs/api-reference/latest/crm/activities/calls/guide
    #>
    [CmdletBinding(DefaultParameterSetName = 'List')]
    param ()
    DynamicParam { Import-HubSpotTemplateParameter Get-HubSpotObject }

    process {
        Get-HubSpotObject -ObjectType 'calls' @PSBoundParameters
    }
}