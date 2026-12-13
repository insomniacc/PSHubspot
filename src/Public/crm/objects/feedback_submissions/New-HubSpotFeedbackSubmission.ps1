function New-HubSpotFeedbackSubmission {
    <#
    .SYNOPSIS
        Creates a record in HubSpot feedback submissions
    .DESCRIPTION
        Creates a record with the given properties, optionally associated with other records.
    .NOTES
        Uses New-HubSpotObject as a template function, with -ObjectType feedback_submissions.
    .EXAMPLE
        New-HubSpotFeedbackSubmission -Properties @{ hs_content = 'Example' }
    .LINK
        https://developers.hubspot.com/docs/api-reference/latest/crm/objects/feedback-submissions/guide
    #>
    [Diagnostics.CodeAnalysis.SuppressMessageAttribute('PSShouldProcess', '')]
    [CmdletBinding(SupportsShouldProcess)]
    param ()
    DynamicParam { Import-HubSpotTemplateParameter New-HubSpotObject }

    process {
        New-HubSpotObject -ObjectType 'feedback_submissions' @PSBoundParameters
    }
}