function Get-HubSpotCrmCard {
    <#
    .SYNOPSIS
        Retrieves an app's classic CRM cards
    .DESCRIPTION
        Returns the CRM cards of an app, or one card. -SampleResponse returns an example of the data a card's target URL should return.
        Uses the developer API key (see Set-HubSpotAuth -DeveloperApiKey).
    .OUTPUTS
        PSCustomObject. The cards.
    .EXAMPLE
        Get-HubSpotCrmCard -AppId 123456
    .EXAMPLE
        Get-HubSpotCrmCard -SampleResponse
    .LINK
        https://developers.hubspot.com/docs/api-reference/latest/crm/extensions/crm-cards/guide
    #>
    [CmdletBinding(DefaultParameterSetName = 'App')]
    param (
        [Parameter(Mandatory, ParameterSetName = 'App')]
        [string]
        #The app's ID
        $AppId,
        [Parameter(ParameterSetName = 'App', ValueFromPipelineByPropertyName)]
        [Alias('id')]
        [string]
        #The card's ID, by default all cards are returned
        $CardId,
        [Parameter(Mandatory, ParameterSetName = 'Sample')]
        [switch]
        #Returns a sample of the response a card's target URL should send
        $SampleResponse
    )

    process {
        if($SampleResponse){
            Invoke-HubSpotRestMethod -Uri 'crm/extensions/cards-dev/2026-09/sample-response' -UseDeveloperApiKey
        }elseif($CardId){
            Invoke-HubSpotRestMethod -Uri "crm/extensions/cards-dev/2026-09/$AppId/$CardId" -UseDeveloperApiKey
        }else{
            (Invoke-HubSpotRestMethod -Uri "crm/extensions/cards-dev/2026-09/$AppId" -UseDeveloperApiKey).results
        }
    }
}
