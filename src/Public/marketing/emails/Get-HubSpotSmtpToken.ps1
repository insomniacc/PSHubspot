function Get-HubSpotSmtpToken {
    <#
    .SYNOPSIS
        Retrieves transactional email SMTP API tokens
    .DESCRIPTION
        Returns the SMTP API tokens for sending transactional email through HubSpot's SMTP server, by campaign, or one token. Needs the transactional email add-on.
        Passwords are only returned when a token is created or its password reset.
    .OUTPUTS
        PSCustomObject. Tokens with id, campaignName, emailCampaignId and createContact.
    .EXAMPLE
        Get-HubSpotSmtpToken -CampaignName 'Order confirmations'
    .LINK
        https://developers.hubspot.com/docs/api-reference/latest/marketing/transactional-emails/guide
    #>
    [CmdletBinding(DefaultParameterSetName = 'List')]
    param (
        [Parameter(Mandatory, ParameterSetName = 'Id', ValueFromPipelineByPropertyName)]
        [Alias('id')]
        [string]
        #The token's ID
        $TokenId,
        [Parameter(ParameterSetName = 'List')]
        [string]
        #Only returns tokens of this campaign name
        $CampaignName,
        [Parameter(ParameterSetName = 'List')]
        [string]
        #Only returns tokens of this email campaign ID
        $EmailCampaignId
    )

    process {
        if($TokenId){
            Invoke-HubSpotRestMethod -Uri "marketing/transactional/2026-09/smtp-tokens/$TokenId"
        }else{
            $Query = @{ limit = 100; campaignName = $CampaignName; emailCampaignId = $EmailCampaignId }
            Invoke-HubSpotRestMethod -Uri 'marketing/transactional/2026-09/smtp-tokens' -Query $Query -Paginate
        }
    }
}
