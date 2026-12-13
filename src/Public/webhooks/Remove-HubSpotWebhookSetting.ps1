function Remove-HubSpotWebhookSetting {
    <#
    .SYNOPSIS
        Deletes an app's webhook settings
    .DESCRIPTION
        Deletes the webhook settings of an app.
        Uses the developer API key (see Set-HubSpotAuth -DeveloperApiKey).
    .EXAMPLE
        Remove-HubSpotWebhookSetting -AppId 123456
    .LINK
        https://developers.hubspot.com/docs/api-reference/latest/webhooks/guide
    #>
    [CmdletBinding(SupportsShouldProcess, ConfirmImpact = 'High')]
    param (
        [Parameter(Mandatory)]
        [string]
        #The app's ID
        $AppId
    )

    if($PSCmdlet.ShouldProcess("app $AppId", 'Delete webhook settings')){
        Invoke-HubSpotRestMethod -Uri "app-webhooks/2026-09/$AppId/settings" -Method Delete -UseDeveloperApiKey
    }
}
