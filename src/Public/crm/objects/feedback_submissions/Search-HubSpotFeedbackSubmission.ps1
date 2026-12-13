function Search-HubSpotFeedbackSubmission {
    <#
    .SYNOPSIS
        Searches feedback submissions in HubSpot
    .DESCRIPTION
        Searches feedback submissions with filters, a text query and sorting.
    .NOTES
        Uses Search-HubSpotObject as a template function, with -ObjectType feedback_submissions.
    .EXAMPLE
        Search-HubSpotFeedbackSubmission -Filter @{ propertyName = 'hs_content'; operator = 'HAS_PROPERTY' } -Limit 10
        Returns 10 feedback submissions that have a value for hs_content
    .LINK
        https://developers.hubspot.com/docs/api-reference/latest/crm/objects/feedback-submissions/guide
    #>
    [CmdletBinding()]
    param ()
    DynamicParam { Import-HubSpotTemplateParameter Search-HubSpotObject }

    process {
        Search-HubSpotObject -ObjectType 'feedback_submissions' @PSBoundParameters
    }
}