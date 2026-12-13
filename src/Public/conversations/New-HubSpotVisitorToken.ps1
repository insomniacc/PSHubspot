function New-HubSpotVisitorToken {
    <#
    .SYNOPSIS
        Creates a token that identifies a website visitor to the chat widget
    .DESCRIPTION
        Generates a visitor identification token for a signed in user of your website. Pass it to the chat widget, with the same email address, so chats are associated with the right contact.
    .OUTPUTS
        PSCustomObject. token.
    .EXAMPLE
        (New-HubSpotVisitorToken -Email jane@example.com -FirstName Jane -LastName Doe).token
    .LINK
        https://developers.hubspot.com/docs/api-reference/latest/conversations/visitor-identification/create-visitor-identification
    #>
    [CmdletBinding(SupportsShouldProcess)]
    param (
        [Parameter(Mandatory, Position = 0, ValueFromPipelineByPropertyName)]
        [string]
        #The visitor's email address
        $Email,
        [Parameter(ValueFromPipelineByPropertyName)]
        [string]
        #The visitor's first name
        $FirstName,
        [Parameter(ValueFromPipelineByPropertyName)]
        [string]
        #The visitor's last name
        $LastName,
        [Parameter()]
        [hashtable]
        #Context for HubSpot's customer agent (hsCustomerAgentContext), by default empty
        $CustomerAgentContext = @{}
    )

    process {
        $Body = @{ email = $Email; hsCustomerAgentContext = $CustomerAgentContext }
        if($FirstName){ $Body.firstName = $FirstName }
        if($LastName){ $Body.lastName = $LastName }
        if($PSCmdlet.ShouldProcess($Email, 'Create visitor token')){
            Invoke-HubSpotRestMethod -Uri 'visitor-identification/2026-09/tokens/create' -Method Post -Body $Body
        }
    }
}
