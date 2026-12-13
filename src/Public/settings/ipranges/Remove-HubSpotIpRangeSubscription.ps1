function Remove-HubSpotIpRangeSubscription {
    <#
    .SYNOPSIS
        Deletes an IP range change subscription
    .DESCRIPTION
        Deletes a webhook URL subscription of an app.
        Uses the developer API key (see Set-HubSpotAuth -DeveloperApiKey).
    .EXAMPLE
        Remove-HubSpotIpRangeSubscription -AppId 123456 -Id 42
    .LINK
        https://developers.hubspot.com/docs/api-reference/latest/account/ip-ranges/guide
    #>
    [CmdletBinding(SupportsShouldProcess, ConfirmImpact = 'High')]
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
        if($PSCmdlet.ShouldProcess("app $AppId IP range subscription $Id", 'Delete')){
            Invoke-HubSpotRestMethod -Uri "meta/network-origins/2026-09/ip-ranges/webhook-subscriptions/$AppId/$Id" -Method Delete -UseDeveloperApiKey
        }
    }
}
