function Remove-HubSpotProject {
    <#
    .SYNOPSIS
        Archives (deletes) a record in HubSpot projects
    .DESCRIPTION
        Moves a record to the recycle bin (restorable for 90 days), or permanently deletes it with -GDPR.
    .NOTES
        Uses Remove-HubSpotObject as a template function, with -ObjectType projects.
    .EXAMPLE
        Remove-HubSpotProject -Id 123
    .LINK
        https://developers.hubspot.com/docs/api-reference/latest/crm/objects/projects/guide
    #>
    [Diagnostics.CodeAnalysis.SuppressMessageAttribute('PSShouldProcess', '')]
    [CmdletBinding(SupportsShouldProcess, ConfirmImpact = 'High', DefaultParameterSetName = 'Archive')]
    param ()
    DynamicParam { Import-HubSpotTemplateParameter Remove-HubSpotObject }

    process {
        Remove-HubSpotObject -ObjectType 'projects' @PSBoundParameters
    }
}