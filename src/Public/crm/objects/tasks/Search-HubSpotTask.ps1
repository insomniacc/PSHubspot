function Search-HubSpotTask {
    <#
    .SYNOPSIS
        Searches tasks in HubSpot
    .DESCRIPTION
        Searches tasks with filters, a text query and sorting.
    .NOTES
        Uses Search-HubSpotObject as a template function, with -ObjectType tasks.
    .EXAMPLE
        Search-HubSpotTask -Filter @{ propertyName = 'hs_task_subject'; operator = 'HAS_PROPERTY' } -Limit 10
        Returns 10 tasks that have a value for hs_task_subject
    .LINK
        https://developers.hubspot.com/docs/api-reference/latest/crm/activities/tasks/guide
    #>
    [CmdletBinding()]
    param ()
    DynamicParam { Import-HubSpotTemplateParameter Search-HubSpotObject }

    process {
        Search-HubSpotObject -ObjectType 'tasks' @PSBoundParameters
    }
}