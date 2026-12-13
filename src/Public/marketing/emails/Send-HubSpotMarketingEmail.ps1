function Send-HubSpotMarketingEmail {
    <#
    .SYNOPSIS
        Sends a marketing or transactional email to one recipient
    .DESCRIPTION
        Sends a published email made for single sends to one recipient, filling in its personalization tokens.
        Make one in HubSpot's email tool (an automated email with the send method "Through an API"), or with New-HubSpotMarketingEmail -Properties @{ state = 'AUTOMATED_DRAFT'; subcategory = 'marketing_single_send_api' } and Publish-HubSpotMarketingEmail.
        -Transactional sends a transactional email, which needs the transactional email add-on. Single sends of marketing emails need Marketing Hub Enterprise.
        The send is asynchronous: the result has a statusId and status.
    .OUTPUTS
        PSCustomObject. The send's status.
    .EXAMPLE
        Send-HubSpotMarketingEmail -EmailId 123 -To 'jane@example.com' -ContactProperties @{ firstname = 'Jane' } -CustomProperties @{ orderNumber = '1001' }
    .LINK
        https://developers.hubspot.com/docs/api-reference/latest/marketing/single-send/guide
    .LINK
        https://developers.hubspot.com/docs/api-reference/latest/marketing/transactional-emails/guide
    #>
    [CmdletBinding(SupportsShouldProcess)]
    param (
        [Parameter(Mandatory)]
        [long]
        #The ID of the email to send
        $EmailId,
        [Parameter(Mandatory, ValueFromPipelineByPropertyName)]
        [Alias('email')]
        [string]
        #The recipient's email address
        $To,
        [Parameter()]
        [string]
        #The sender, e.g 'Jane <jane@example.com>', by default the email's
        $From,
        [Parameter()]
        [string[]]
        #Reply-to addresses
        $ReplyTo = @(),
        [Parameter()]
        [string[]]
        #Cc addresses
        $Cc = @(),
        [Parameter()]
        [string[]]
        #Bcc addresses
        $Bcc = @(),
        [Parameter()]
        [string]
        #An ID for the send, so the same send is not repeated
        $SendId,
        [Parameter()]
        [hashtable]
        #Contact property values for the recipient's personalization tokens, also saved to the contact
        $ContactProperties = @{},
        [Parameter()]
        [hashtable]
        #Values for the email's custom tokens, e.g {{ custom.orderNumber }}
        $CustomProperties = @{},
        [Parameter()]
        [switch]
        #Sends a transactional email
        $Transactional
    )

    process {
        $Message = @{ to = $To; replyTo = $ReplyTo; cc = $Cc; bcc = $Bcc }
        if($From){ $Message.from = $From }
        if($SendId){ $Message.sendId = $SendId }
        $Body = @{ emailId = $EmailId; message = $Message; contactProperties = $ContactProperties; customProperties = $CustomProperties }
        $Uri = if($Transactional){ 'marketing/transactional/2026-09/single-email/send' }else{ 'marketing/email-campaigns/2026-09/single-send' }
        if($PSCmdlet.ShouldProcess($To, "Send email $EmailId")){
            Invoke-HubSpotRestMethod -Uri $Uri -Method Post -Body $Body
        }
    }
}
