function Remove-HubSpotTask {
    <#
    .SYNOPSIS
        Archives (deletes) a record in HubSpot tasks
    .DESCRIPTION
        Moves a record to the recycle bin (restorable for 90 days), or permanently deletes it with -GDPR.
    .NOTES
        Uses Remove-HubSpotObject as a template function, with -ObjectType tasks.
    .EXAMPLE
        Remove-HubSpotTask -Id 123
    .LINK
        https://developers.hubspot.com/docs/api-reference/latest/crm/activities/tasks/guide
    #>
    [Diagnostics.CodeAnalysis.SuppressMessageAttribute('PSShouldProcess', '')]
    [CmdletBinding(SupportsShouldProcess, ConfirmImpact = 'High', DefaultParameterSetName = 'Archive')]
    param ()
    DynamicParam { Import-HubSpotTemplateParameter Remove-HubSpotObject }

    process {
        Remove-HubSpotObject -ObjectType 'tasks' @PSBoundParameters
    }
}