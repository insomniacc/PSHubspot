function New-HubSpotSmtpToken {
    <#
    .SYNOPSIS
        Creates a transactional email SMTP API token
    .DESCRIPTION
        Creates a token (user name and password) for sending transactional email through HubSpot's SMTP server. Needs the transactional email add-on.
        The password is only returned now: store it safely.
    .OUTPUTS
        PSCustomObject. The token, with its password.
    .EXAMPLE
        New-HubSpotSmtpToken -CampaignName 'Order confirmations' -CreateContact
    .LINK
        https://developers.hubspot.com/docs/api-reference/latest/marketing/transactional-emails/guide
    #>
    [CmdletBinding(SupportsShouldProcess)]
    param (
        [Parameter(Mandatory)]
        [string]
        #The name of the email campaign the token's emails are grouped under
        $CampaignName,
        [Parameter()]
        [switch]
        #Creates contacts for recipients that are not contacts yet
        $CreateContact
    )

    if($PSCmdlet.ShouldProcess($CampaignName, 'Create SMTP API token')){
        Invoke-HubSpotRestMethod -Uri 'marketing/transactional/2026-09/smtp-tokens' -Method Post -Body @{ campaignName = $CampaignName; createContact = [bool]$CreateContact }
    }
}
