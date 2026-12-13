function Restore-HubSpotMarketingEmailRevision {
    <#
    .SYNOPSIS
        Restores a marketing email to an earlier revision
    .DESCRIPTION
        Restores a marketing email to a revision from Get-HubSpotMarketingEmailRevision. -ToDraft restores it into the draft only, leaving the live email as it is.
    .OUTPUTS
        None, or with -ToDraft the draft.
    .EXAMPLE
        Restore-HubSpotMarketingEmailRevision -EmailId 123 -RevisionId 4 -ToDraft
    .LINK
        https://developers.hubspot.com/docs/api-reference/latest/marketing/marketing-emails/revisions/restore-from-revision
    #>
    [CmdletBinding(SupportsShouldProcess, ConfirmImpact = 'High')]
    param (
        [Parameter(Mandatory)]
        [string]
        #The email's ID
        $EmailId,
        [Parameter(Mandatory, ValueFromPipelineByPropertyName)]
        [Alias('id')]
        [string]
        #The revision's ID
        $RevisionId,
        [Parameter()]
        [switch]
        #Restores into the draft only
        $ToDraft
    )

    process {
        if(-not $PSCmdlet.ShouldProcess("marketing email $EmailId", "Restore revision $RevisionId$(if($ToDraft){ ' to the draft' })")){ return }
        $Uri = "marketing/emails/2026-09/$EmailId/revisions/$RevisionId/restore"
        if($ToDraft){
            Invoke-HubSpotRestMethod -Uri "$Uri-to-draft" -Method Post
        }else{
            $null = Invoke-HubSpotRestMethod -Uri $Uri -Method Post
        }
    }
}
