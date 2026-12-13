function Set-HubSpotTask {
    <#
    .SYNOPSIS
        Updates a record in HubSpot tasks
    .DESCRIPTION
        Updates the given properties of a record, found by ID or by a unique property with -IdProperty.
    .NOTES
        Uses Set-HubSpotObject as a template function, with -ObjectType tasks.
    .EXAMPLE
        Set-HubSpotTask -Id 123 -Properties @{ hs_task_subject = 'Example' }
    .LINK
        https://developers.hubspot.com/docs/api-reference/latest/crm/activities/tasks/guide
    #>
    [Diagnostics.CodeAnalysis.SuppressMessageAttribute('PSShouldProcess', '')]
    [CmdletBinding(SupportsShouldProcess)]
    param ()
    DynamicParam { Import-HubSpotTemplateParameter Set-HubSpotObject }

    process {
        Set-HubSpotObject -ObjectType 'tasks' @PSBoundParameters
    }
}