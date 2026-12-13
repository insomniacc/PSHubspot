function New-HubSpotTask {
    <#
    .SYNOPSIS
        Creates a record in HubSpot tasks
    .DESCRIPTION
        Creates a record with the given properties, optionally associated with other records.
    .NOTES
        Uses New-HubSpotObject as a template function, with -ObjectType tasks.
    .EXAMPLE
        New-HubSpotTask -Properties @{ hs_task_subject = 'Example' }
    .LINK
        https://developers.hubspot.com/docs/api-reference/latest/crm/activities/tasks/guide
    #>
    [Diagnostics.CodeAnalysis.SuppressMessageAttribute('PSShouldProcess', '')]
    [CmdletBinding(SupportsShouldProcess)]
    param ()
    DynamicParam { Import-HubSpotTemplateParameter New-HubSpotObject }

    process {
        New-HubSpotObject -ObjectType 'tasks' @PSBoundParameters
    }
}