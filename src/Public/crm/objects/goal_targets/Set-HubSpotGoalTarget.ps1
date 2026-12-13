function Set-HubSpotGoalTarget {
    <#
    .SYNOPSIS
        Updates a record in HubSpot goal targets
    .DESCRIPTION
        Updates the given properties of a record, found by ID or by a unique property with -IdProperty.
    .NOTES
        Uses Set-HubSpotObject as a template function, with -ObjectType goal_targets.
    .EXAMPLE
        Set-HubSpotGoalTarget -Id 123 -Properties @{ hs_goal_name = 'Example' }
    .LINK
        https://developers.hubspot.com/docs/api-reference/latest/crm/objects/goals/guide
    #>
    [Diagnostics.CodeAnalysis.SuppressMessageAttribute('PSShouldProcess', '')]
    [CmdletBinding(SupportsShouldProcess)]
    param ()
    DynamicParam { Import-HubSpotTemplateParameter Set-HubSpotObject }

    process {
        Set-HubSpotObject -ObjectType 'goal_targets' @PSBoundParameters
    }
}