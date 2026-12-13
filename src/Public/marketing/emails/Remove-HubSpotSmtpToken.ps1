function Remove-HubSpotSmtpToken {
    <#
    .SYNOPSIS
        Deletes a transactional email SMTP API token
    .DESCRIPTION
        Deletes an SMTP API token, so it can no longer send email.
    .OUTPUTS
        None.
    .EXAMPLE
        Get-HubSpotSmtpToken -CampaignName 'Old campaign' | Remove-HubSpotSmtpToken
    .LINK
        https://developers.hubspot.com/docs/api-reference/latest/marketing/transactional-emails/guide
    #>
    [CmdletBinding(SupportsShouldProcess, ConfirmImpact = 'High')]
    param (
        [Parameter(Mandatory, ValueFromPipelineByPropertyName)]
        [Alias('id')]
        [string]
        #The token's ID
        $TokenId
    )

    process {
        if($PSCmdlet.ShouldProcess("SMTP API token $TokenId", 'Delete')){
            $null = Invoke-HubSpotRestMethod -Uri "marketing/transactional/2026-09/smtp-tokens/$TokenId" -Method Delete
        }
    }
}
