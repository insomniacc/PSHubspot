function New-HubSpotMarketingEmail {
    <#
    .SYNOPSIS
        Creates a marketing email
    .DESCRIPTION
        Creates a draft marketing email. -Properties takes any other field of the email, such as content, from, to, subscriptionDetails or campaign.
        Use Copy-HubSpotMarketingEmail to start from an existing email, and Publish-HubSpotMarketingEmail to send it.
    .OUTPUTS
        PSCustomObject. The email.
    .EXAMPLE
        New-HubSpotMarketingEmail -Name 'March newsletter' -Subject 'News for March' -Properties @{ from = @{ fromName = 'Jane'; replyTo = 'jane@example.com' } }
    .EXAMPLE
        New-HubSpotMarketingEmail -Name 'Order confirmation' -Subject 'Order {{ custom.orderNumber }}' -Properties @{ state = 'AUTOMATED_DRAFT'; subcategory = 'marketing_single_send_api' } | Publish-HubSpotMarketingEmail
        Creates and publishes an email for single sends with Send-HubSpotMarketingEmail
    .LINK
        https://developers.hubspot.com/docs/api-reference/latest/marketing/marketing-emails/create-email
    #>
    [CmdletBinding(SupportsShouldProcess)]
    param (
        [Parameter(Mandatory, Position = 0)]
        [string]
        #The email's internal name
        $Name,
        [Parameter(Position = 1)]
        [string]
        #The email's subject line
        $Subject,
        [Parameter()]
        [hashtable]
        #Other fields of the email
        $Properties = @{}
    )

    $Body = $Properties.Clone()
    $Body.name = $Name
    if($Subject){ $Body.subject = $Subject }
    if($PSCmdlet.ShouldProcess($Name, 'Create marketing email')){
        Invoke-HubSpotRestMethod -Uri 'marketing/emails/2026-09' -Method Post -Body $Body
    }
}
