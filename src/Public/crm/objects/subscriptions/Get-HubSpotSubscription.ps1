function Get-HubSpotSubscription {
    <#
    .SYNOPSIS
        Retrieves commerce subscriptions from HubSpot
    .DESCRIPTION
        Gets a record by ID (or by a unique property with -IdProperty), or lists all commerce subscriptions.
    .NOTES
        Uses Get-HubSpotObject as a template function, with -ObjectType subscriptions.
    .EXAMPLE
        Get-HubSpotSubscription -Limit 10 -Properties hs_name
        Returns 10 commerce subscriptions with the hs_name property
    .LINK
        https://developers.hubspot.com/docs/api-reference/latest/crm/objects/commerce-subscriptions/guide
    #>
    [CmdletBinding(DefaultParameterSetName = 'List')]
    param ()
    DynamicParam { Import-HubSpotTemplateParameter Get-HubSpotObject }

    process {
        Get-HubSpotObject -ObjectType 'subscriptions' @PSBoundParameters
    }
}