function Remove-HubSpotCrmCard {
    <#
    .SYNOPSIS
        Deletes a classic CRM card
    .DESCRIPTION
        Deletes an app's CRM card. Uses the developer API key (see Set-HubSpotAuth -DeveloperApiKey).
    .EXAMPLE
        Remove-HubSpotCrmCard -AppId 123456 -CardId 789
    .LINK
        https://developers.hubspot.com/docs/api-reference/latest/crm/extensions/crm-cards/guide
    #>
    [CmdletBinding(SupportsShouldProcess, ConfirmImpact = 'High')]
    param (
        [Parameter(Mandatory)]
        [string]
        #The app's ID
        $AppId,
        [Parameter(Mandatory, ValueFromPipelineByPropertyName)]
        [Alias('id')]
        [string]
        #The card's ID
        $CardId
    )

    process {
        if($PSCmdlet.ShouldProcess("CRM card $CardId", 'Delete')){
            Invoke-HubSpotRestMethod -Uri "crm/extensions/cards-dev/2026-09/$AppId/$CardId" -Method Delete -UseDeveloperApiKey
        }
    }
}
