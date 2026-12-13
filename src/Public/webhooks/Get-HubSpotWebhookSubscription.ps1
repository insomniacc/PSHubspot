function Get-HubSpotWebhookSubscription {
    <#
    .SYNOPSIS
        Retrieves an app's webhook subscriptions
    .DESCRIPTION
        Returns the events an app subscribes to, or one subscription by ID.
        Uses the developer API key (see Set-HubSpotAuth -DeveloperApiKey).
    .OUTPUTS
        PSCustomObject. id, eventType, propertyName, active, createdAt and updatedAt.
    .EXAMPLE
        Get-HubSpotWebhookSubscription -AppId 123456 | Where-Object active
    .LINK
        https://developers.hubspot.com/docs/api-reference/latest/webhooks/guide
    #>
    [CmdletBinding()]
    param (
        [Parameter(Mandatory)]
        [string]
        #The app's ID
        $AppId,
        [Parameter(Position = 0, ValueFromPipelineByPropertyName)]
        [string]
        #The subscription ID, by default all subscriptions are returned
        $Id
    )

    process {
        if($Id){
            Invoke-HubSpotRestMethod -Uri "app-webhooks/2026-09/$AppId/subscriptions/$Id" -UseDeveloperApiKey
        }else{
            (Invoke-HubSpotRestMethod -Uri "app-webhooks/2026-09/$AppId/subscriptions" -UseDeveloperApiKey).results
        }
    }
}
