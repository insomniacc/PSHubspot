function Reset-HubSpotMarketingEmailDraft {
    <#
    .SYNOPSIS
        Discards a marketing email's draft
    .DESCRIPTION
        Resets a marketing email's draft to the live version, discarding the unpublished changes.
    .OUTPUTS
        None.
    .EXAMPLE
        Reset-HubSpotMarketingEmailDraft -EmailId 123
    .LINK
        https://developers.hubspot.com/docs/api-reference/latest/marketing/marketing-emails/revisions/reset-draft
    #>
    [CmdletBinding(SupportsShouldProcess, ConfirmImpact = 'High')]
    param (
        [Parameter(Mandatory, ValueFromPipelineByPropertyName)]
        [Alias('id')]
        [string]
        #The email's ID
        $EmailId
    )

    process {
        if($PSCmdlet.ShouldProcess("marketing email $EmailId", 'Discard draft')){
            $null = Invoke-HubSpotRestMethod -Uri "marketing/emails/2026-09/$EmailId/draft/reset" -Method Post
        }
    }
}
