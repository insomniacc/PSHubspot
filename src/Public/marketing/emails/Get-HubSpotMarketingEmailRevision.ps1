function Get-HubSpotMarketingEmailRevision {
    <#
    .SYNOPSIS
        Retrieves a marketing email's revisions
    .DESCRIPTION
        Returns a marketing email's saved versions, newest first, or one revision.
    .OUTPUTS
        PSCustomObject. Revisions with id, updatedAt, user and the email as it was (object).
    .EXAMPLE
        Get-HubSpotMarketingEmailRevision -EmailId 123 -Limit 5
    .LINK
        https://developers.hubspot.com/docs/api-reference/latest/marketing/marketing-emails/revisions/get-revisions
    #>
    [CmdletBinding()]
    param (
        [Parameter(Mandatory, ValueFromPipelineByPropertyName)]
        [Alias('id')]
        [string]
        #The email's ID
        $EmailId,
        [Parameter()]
        [string]
        #The revision's ID
        $RevisionId,
        [Parameter()]
        [int]
        #The maximum number of revisions to return
        $Limit = 0
    )

    process {
        if($RevisionId){
            Invoke-HubSpotRestMethod -Uri "marketing/emails/2026-09/$EmailId/revisions/$RevisionId"
        }else{
            Invoke-HubSpotRestMethod -Uri "marketing/emails/2026-09/$EmailId/revisions" -Query @{ limit = 100 } -Paginate -Limit $Limit
        }
    }
}
