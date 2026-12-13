function New-HubSpotCrmCard {
    <#
    .SYNOPSIS
        Creates a classic CRM card for an app
    .DESCRIPTION
        Creates a card shown on records of the given object types. HubSpot fetches its data from -TargetUrl, sending the record's properties listed in -ObjectType.
        Uses the developer API key (see Set-HubSpotAuth -DeveloperApiKey).
    .OUTPUTS
        PSCustomObject. The new card.
    .EXAMPLE
        New-HubSpotCrmCard -AppId 123456 -Title 'Orders' -TargetUrl 'https://example.com/hubspot/orders' -ObjectType @{ contacts = 'email'; companies = 'domain' } -DisplayProperties @{ name = 'total'; label = 'Total'; dataType = 'CURRENCY'; options = @() }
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
        [string]
        #The card's title
        $Title,
        [Parameter(Mandatory)]
        [string]
        #The URL HubSpot fetches the card's data from
        $TargetUrl,
        [Parameter(Mandatory)]
        [hashtable]
        #The object types (companies, contacts, deals, marketing_events, tickets) to show the card on, and the properties sent to -TargetUrl for each
        $ObjectType,
        [Parameter()]
        [hashtable[]]
        #The properties the card shows, each with name, label, dataType and options
        $DisplayProperties = @(),
        [Parameter()]
        [string[]]
        #The base URLs the card's actions may call
        $BaseUrls = @()
    )

    $Body = @{
        title   = $Title
        fetch   = @{ cardType = 'EXTERNAL'; targetUrl = $TargetUrl; objectTypes = @($ObjectType.Keys | ForEach-Object { @{ name = $_; propertiesToSend = @($ObjectType[$_]) } }) }
        display = @{ properties = @($DisplayProperties) }
        actions = @{ baseUrls = @($BaseUrls) }
    }
    if($PSCmdlet.ShouldProcess("app $AppId", "Create CRM card $Title")){
        Invoke-HubSpotRestMethod -Uri "crm/extensions/cards-dev/2026-09/$AppId" -Method Post -Body $Body -UseDeveloperApiKey
    }
}
