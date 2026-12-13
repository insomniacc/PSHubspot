function Remove-HubSpotGoalTarget {
    <#
    .SYNOPSIS
        Archives (deletes) a record in HubSpot goal targets
    .DESCRIPTION
        Moves a record to the recycle bin (restorable for 90 days), or permanently deletes it with -GDPR.
    .NOTES
        Uses Remove-HubSpotObject as a template function, with -ObjectType goal_targets.
    .EXAMPLE
        Remove-HubSpotGoalTarget -Id 123
    .LINK
        https://developers.hubspot.com/docs/api-reference/latest/crm/objects/goals/guide
    #>
    [Diagnostics.CodeAnalysis.SuppressMessageAttribute('PSShouldProcess', '')]
    [CmdletBinding(SupportsShouldProcess, ConfirmImpact = 'High', DefaultParameterSetName = 'Archive')]
    param ()
    DynamicParam { Import-HubSpotTemplateParameter Remove-HubSpotObject }

    process {
        Remove-HubSpotObject -ObjectType 'goal_targets' @PSBoundParameters
    }
}