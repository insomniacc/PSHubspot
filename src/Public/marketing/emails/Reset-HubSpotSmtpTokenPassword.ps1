function Reset-HubSpotSmtpTokenPassword {
    <#
    .SYNOPSIS
        Resets a transactional email SMTP API token's password
    .DESCRIPTION
        Gives an SMTP API token a new password; the old one stops working. The new password is only returned now: store it safely.
    .OUTPUTS
        PSCustomObject. The token, with its new password.
    .EXAMPLE
        Reset-HubSpotSmtpTokenPassword -TokenId 123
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
        if($PSCmdlet.ShouldProcess("SMTP API token $TokenId", 'Reset password')){
            Invoke-HubSpotRestMethod -Uri "marketing/transactional/2026-09/smtp-tokens/$TokenId/password-reset" -Method Post
        }
    }
}
