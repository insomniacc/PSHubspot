function Get-HubSpotFeedbackSubmission {
    <#
    .SYNOPSIS
        Retrieves feedback submissions from HubSpot
    .DESCRIPTION
        Gets a record by ID (or by a unique property with -IdProperty), or lists all feedback submissions.
    .NOTES
        Uses Get-HubSpotObject as a template function, with -ObjectType feedback_submissions.
    .EXAMPLE
        Get-HubSpotFeedbackSubmission -Limit 10 -Properties hs_content
        Returns 10 feedback submissions with the hs_content property
    .LINK
        https://developers.hubspot.com/docs/api-reference/latest/crm/objects/feedback-submissions/guide
    #>
    [CmdletBinding(DefaultParameterSetName = 'List')]
    param ()
    DynamicParam { Import-HubSpotTemplateParameter Get-HubSpotObject }

    process {
        Get-HubSpotObject -ObjectType 'feedback_submissions' @PSBoundParameters
    }
}