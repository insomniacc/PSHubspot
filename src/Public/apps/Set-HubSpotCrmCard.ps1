function Set-HubSpotCrmCard {
    <#
    .SYNOPSIS
        Updates a classic CRM card
    .DESCRIPTION
        Changes the given settings of an app's CRM card. -ObjectType, -DisplayProperties and -BaseUrls replace the card's current values.
        Uses the developer API key (see Set-HubSpotAuth -DeveloperApiKey).
    .OUTPUTS
        PSCustomObject. The updated card.
    .EXAMPLE
        Set-HubSpotCrmCard -AppId 123456 -CardId 789 -Title 'Recent orders'
    .LINK
        https://developers.hubspot.com/docs/api-reference/latest/crm/extensions/crm-cards/guide
    #>
    [CmdletBinding(SupportsShouldProcess)]
    param (
        [Parameter(Mandatory)]
        [string]
        #The app's ID
        $AppId,
        [Parameter(Mandatory, ValueFromPipelineByPropertyName)]
        [Alias('id')]
        [string]
        #The card's ID
        $CardId,
        [Parameter()]
        [string]
        #The card's title
        $Title,
        [Parameter()]
        [string]
        #The URL HubSpot fetches the card's data from
        $TargetUrl,
        [Parameter()]
        [hashtable]
        #The object types to show the card on, and the properties sent to the target URL for each
        $ObjectType,
        [Parameter()]
        [hashtable[]]
        #The properties the card shows, each with name, label, dataType and options
        $DisplayProperties,
        [Parameter()]
        [string[]]
        #The base URLs the card's actions may call
        $BaseUrls
    )

    process {
        $Body = @{}
        if($Title){ $Body.title = $Title }
        if($TargetUrl -or $ObjectType){
            # objectTypes is required whenever fetch is sent
            $Current = if($ObjectType){ $null }else{ Get-HubSpotCrmCard -AppId $AppId -CardId $CardId -ErrorAction Stop }
            $Body.fetch = @{
                objectTypes = @(if($ObjectType){ $ObjectType.Keys | ForEach-Object { @{ name = $_; propertiesToSend = @($ObjectType[$_]) } } }else{ $Current.fetch.objectTypes })
            }
            if($TargetUrl){ $Body.fetch.targetUrl = $TargetUrl }
        }
        if($PSBoundParameters.ContainsKey('DisplayProperties')){ $Body.display = @{ properties = @($DisplayProperties) } }
        if($PSBoundParameters.ContainsKey('BaseUrls')){ $Body.actions = @{ baseUrls = @($BaseUrls) } }

        if($PSCmdlet.ShouldProcess("CRM card $CardId", 'Update')){
            Invoke-HubSpotRestMethod -Uri "crm/extensions/cards-dev/2026-09/$AppId/$CardId" -Method Patch -Body $Body -UseDeveloperApiKey
        }
    }
}
