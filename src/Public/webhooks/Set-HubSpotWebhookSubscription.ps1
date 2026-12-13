function Set-HubSpotWebhookSubscription {
    <#
    .SYNOPSIS
        Pauses or resumes an app's webhook subscriptions
    .DESCRIPTION
        Sets whether HubSpot sends the events of webhook subscriptions. Several subscriptions are updated in one batch call.
        Active subscriptions need the app's webhook URL, see Set-HubSpotWebhookSetting.
        Uses the developer API key (see Set-HubSpotAuth -DeveloperApiKey).
    .OUTPUTS
        PSCustomObject. The updated subscriptions.
    .EXAMPLE
        Set-HubSpotWebhookSubscription -AppId 123456 -Id 8972756 -Active $false
    .EXAMPLE
        Get-HubSpotWebhookSubscription -AppId 123456 | Set-HubSpotWebhookSubscription -AppId 123456 -Active $true
        Resumes all the app's subscriptions in one call
    .LINK
        https://developers.hubspot.com/docs/api-reference/latest/webhooks/guide
    #>
    [CmdletBinding(SupportsShouldProcess)]
    param (
        [Parameter(Mandatory)]
        [string]
        #The app's ID
        $AppId,
        [Parameter(Mandatory, Position = 0, ValueFromPipelineByPropertyName)]
        [string[]]
        #The subscription IDs
        $Id,
        [Parameter(Mandatory)]
        [bool]
        #Whether events are sent
        $Active
    )

    begin {
        $Ids = [System.Collections.Generic.List[string]]::new()
    }
    process {
        foreach($SubscriptionId in $Id){
            if($PSCmdlet.ShouldProcess("app $AppId subscription $SubscriptionId", $(if($Active){ 'Resume' }else{ 'Pause' }))){ $Ids.Add($SubscriptionId) }
        }
    }
    end {
        if($Ids.Count -eq 1){
            Invoke-HubSpotRestMethod -Uri "app-webhooks/2026-09/$AppId/subscriptions/$($Ids[0])" -Method Patch -Body @{ active = $Active } -UseDeveloperApiKey
        }elseif($Ids.Count){
            (Invoke-HubSpotRestMethod -Uri "app-webhooks/2026-09/$AppId/subscriptions/batch/update" -Method Post -Body @{ inputs = @($Ids | ForEach-Object { @{ id = $_; active = $Active } }) } -UseDeveloperApiKey).results
        }
    }
}
