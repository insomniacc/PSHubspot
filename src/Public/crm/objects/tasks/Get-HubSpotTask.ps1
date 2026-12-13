function Get-HubSpotTask {
    <#
    .SYNOPSIS
        Retrieves tasks from HubSpot
    .DESCRIPTION
        Gets a record by ID (or by a unique property with -IdProperty), or lists all tasks.
    .NOTES
        Uses Get-HubSpotObject as a template function, with -ObjectType tasks.
    .EXAMPLE
        Get-HubSpotTask -Limit 10 -Properties hs_task_subject
        Returns 10 tasks with the hs_task_subject property
    .LINK
        https://developers.hubspot.com/docs/api-reference/latest/crm/activities/tasks/guide
    #>
    [CmdletBinding(DefaultParameterSetName = 'List')]
    param ()
    DynamicParam { Import-HubSpotTemplateParameter Get-HubSpotObject }

    process {
        Get-HubSpotObject -ObjectType 'tasks' @PSBoundParameters
    }
}