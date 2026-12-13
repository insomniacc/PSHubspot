function Get-HubSpotSequenceEnrollment {
    <#
    .SYNOPSIS
        Retrieves a contact's sequence enrollment
    .DESCRIPTION
        Returns the sequence a contact is enrolled in. HubSpot returns 404 for a contact that isn't enrolled.
    .OUTPUTS
        PSCustomObject. The enrollment, with id, sequenceId, sequenceName, enrolledBy, enrolledAt and toEmail.
    .EXAMPLE
        Get-HubSpotContact -Id 123 | Get-HubSpotSequenceEnrollment
    .LINK
        https://developers.hubspot.com/docs/api-reference/latest/automation/sequences/guide
    .LINK
        https://developers.hubspot.com/docs/api-reference/latest/automation/sequences/enrollment/retrieve-enrollment-details
    #>
    [CmdletBinding()]
    param (
        [Parameter(Mandatory, Position = 0, ValueFromPipelineByPropertyName)]
        [Alias('id')]
        [string]
        #The contact's ID
        $ContactId
    )

    process {
        Invoke-HubSpotRestMethod -Uri "automation/sequences/2026-09/enrollments/contact/$ContactId"
    }
}
