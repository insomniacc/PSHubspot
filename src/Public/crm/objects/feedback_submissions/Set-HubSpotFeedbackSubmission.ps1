function Set-HubSpotFeedbackSubmission {
    <#
    .SYNOPSIS
        Updates a record in HubSpot feedback submissions
    .DESCRIPTION
        Updates the given properties of a record, found by ID or by a unique property with -IdProperty.
    .NOTES
        Uses Set-HubSpotObject as a template function, with -ObjectType feedback_submissions.
    .EXAMPLE
        Set-HubSpotFeedbackSubmission -Id 123 -Properties @{ hs_content = 'Example' }
    .LINK
        https://developers.hubspot.com/docs/api-reference/latest/crm/objects/feedback-submissions/guide
    #>
    [Diagnostics.CodeAnalysis.SuppressMessageAttribute('PSShouldProcess', '')]
    [CmdletBinding(SupportsShouldProcess)]
    param ()
    DynamicParam { Import-HubSpotTemplateParameter Set-HubSpotObject }

    process {
        Set-HubSpotObject -ObjectType 'feedback_submissions' @PSBoundParameters
    }
}