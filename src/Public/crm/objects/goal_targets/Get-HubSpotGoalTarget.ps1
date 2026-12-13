function Get-HubSpotGoalTarget {
    <#
    .SYNOPSIS
        Retrieves goal targets from HubSpot
    .DESCRIPTION
        Gets a record by ID (or by a unique property with -IdProperty), or lists all goal targets.
    .NOTES
        Uses Get-HubSpotObject as a template function, with -ObjectType goal_targets.
    .EXAMPLE
        Get-HubSpotGoalTarget -Limit 10 -Properties hs_goal_name
        Returns 10 goal targets with the hs_goal_name property
    .LINK
        https://developers.hubspot.com/docs/api-reference/latest/crm/objects/goals/guide
    #>
    [CmdletBinding(DefaultParameterSetName = 'List')]
    param ()
    DynamicParam { Import-HubSpotTemplateParameter Get-HubSpotObject }

    process {
        Get-HubSpotObject -ObjectType 'goal_targets' @PSBoundParameters
    }
}