function New-HubSpotGoalTarget {
    <#
    .SYNOPSIS
        Creates a record in HubSpot goal targets
    .DESCRIPTION
        Creates a record with the given properties, optionally associated with other records.
    .NOTES
        Uses New-HubSpotObject as a template function, with -ObjectType goal_targets.
    .EXAMPLE
        New-HubSpotGoalTarget -Properties @{ hs_goal_name = 'Example' }
    .LINK
        https://developers.hubspot.com/docs/api-reference/latest/crm/objects/goals/guide
    #>
    [Diagnostics.CodeAnalysis.SuppressMessageAttribute('PSShouldProcess', '')]
    [CmdletBinding(SupportsShouldProcess)]
    param ()
    DynamicParam { Import-HubSpotTemplateParameter New-HubSpotObject }

    process {
        New-HubSpotObject -ObjectType 'goal_targets' @PSBoundParameters
    }
}