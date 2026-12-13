function Move-HubSpotCrmCardView {
    <#
    .SYNOPSIS
        Moves a classic CRM card's views to an app card
    .DESCRIPTION
        Migrates where a classic CRM card is shown on record pages to an app card (UI extension) that replaces it.
        Uses the developer API key (see Set-HubSpotAuth -DeveloperApiKey).
    .OUTPUTS
        PSCustomObject. The migration's result.
    .EXAMPLE
        Move-HubSpotCrmCardView -AppId 123456 -LegacyCrmCardId 789 -AppCardId 1011
    .LINK
        https://developers.hubspot.com/docs/api-reference/latest/crm/extensions/crm-cards/guide
    #>
    [CmdletBinding(SupportsShouldProcess)]
    param (
        [Parameter(Mandatory)]
        [string]
        #The app's ID
        $AppId,
        [Parameter(Mandatory)]
        [long]
        #The classic CRM card's ID
        $LegacyCrmCardId,
        [Parameter(Mandatory)]
        [long]
        #The ID of the app card that replaces it on record pages
        $AppCardId,
        [Parameter()]
        [long]
        #The ID of the app card that replaces it in the help desk
        $HelpdeskAppCardId,
        [Parameter()]
        [long]
        #The ID of the app card that replaces it in record tabs
        $TabAppCardId,
        [Parameter()]
        [switch]
        #Allows the same app card in more than one place
        $AllowDuplicateAppCardIds
    )

    $Body = @{ legacyCrmCardId = $LegacyCrmCardId; appCardId = $AppCardId; allowDuplicateAppCardIds = $AllowDuplicateAppCardIds.IsPresent }
    if($HelpdeskAppCardId){ $Body.helpdeskAppCardId = $HelpdeskAppCardId }
    if($TabAppCardId){ $Body.tabAppCardId = $TabAppCardId }
    if($PSCmdlet.ShouldProcess("CRM card $LegacyCrmCardId", "Move views to app card $AppCardId")){
        Invoke-HubSpotRestMethod -Uri "crm/extensions/cards-dev/2026-09/$AppId/views/migrate" -Method Post -Body $Body -UseDeveloperApiKey
    }
}
