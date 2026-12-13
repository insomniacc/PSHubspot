function Search-HubSpotGoalTarget {
    <#
    .SYNOPSIS
        Searches goal targets in HubSpot
    .DESCRIPTION
        Searches goal targets with filters, a text query and sorting.
    .NOTES
        Uses Search-HubSpotObject as a template function, with -ObjectType goal_targets.
    .EXAMPLE
        Search-HubSpotGoalTarget -Filter @{ propertyName = 'hs_goal_name'; operator = 'HAS_PROPERTY' } -Limit 10
        Returns 10 goal targets that have a value for hs_goal_name
    .LINK
        https://developers.hubspot.com/docs/api-reference/latest/crm/objects/goals/guide
    #>
    [CmdletBinding()]
    param ()
    DynamicParam { Import-HubSpotTemplateParameter Search-HubSpotObject }

    process {
        Search-HubSpotObject -ObjectType 'goal_targets' @PSBoundParameters
    }
}