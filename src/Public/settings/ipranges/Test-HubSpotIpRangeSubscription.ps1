function Test-HubSpotIpRangeSubscription {
    <#
    .SYNOPSIS
        Sends a test notification to an IP range change subscription
    .DESCRIPTION
        Sends a test notification to the subscription's webhook URL.
        Uses the developer API key (see Set-HubSpotAuth -DeveloperApiKey).
    .EXAMPLE
        Test-HubSpotIpRangeSubscription -AppId 123456 -Id 42
    .LINK
        https://developers.hubspot.com/docs/api-reference/latest/account/ip-ranges/guide
    #>
    [CmdletBinding(SupportsShouldProcess)]
    param (
        [Parameter(Mandatory, ValueFromPipelineByPropertyName)]
        [string]
        #The app's ID
        $AppId,
        [Parameter(Mandatory, ValueFromPipelineByPropertyName)]
        [string]
        #The subscription ID
        $Id
    )

    process {
        if($PSCmdlet.ShouldProcess("app $AppId IP range subscription $Id", 'Test')){
            Invoke-HubSpotRestMethod -Uri "meta/network-origins/2026-09/ip-ranges/webhook-subscriptions/$AppId/$Id/test" -Method Post -UseDeveloperApiKey
        }
    }
}
