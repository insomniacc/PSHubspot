function Get-HubSpotProperty {
    <#
    .SYNOPSIS
        Retrieves the property definitions of a CRM object type
    .DESCRIPTION
        Returns every property of the object type, or the named properties (read in one batch call).
    .OUTPUTS
        PSCustomObject. The property definitions (name, label, type, fieldType, groupName, options...).
    .EXAMPLE
        Get-HubSpotProperty -ObjectType contacts | Select-Object name, label, type
    .EXAMPLE
        Get-HubSpotProperty -ObjectType deals -Name dealstage, amount
    .EXAMPLE
        Get-HubSpotProperty -ObjectType contacts -Archived
        Returns archived (deleted) properties
    .LINK
        https://developers.hubspot.com/docs/api-reference/latest/crm/properties/guide
    #>
    [CmdletBinding()]
    param (
        [Parameter(Mandatory)]
        [string]
        #The object type name (e.g contacts) or ID (e.g 0-1, or 2-123456 for a custom object)
        $ObjectType,
        [Parameter(ValueFromPipelineByPropertyName)]
        [string[]]
        #Property names to return, by default all properties are returned
        $Name,
        [Parameter()]
        [switch]
        #Returns archived properties
        $Archived,
        [Parameter()]
        [ValidateSet('non_sensitive', 'sensitive', 'highly_sensitive')]
        [string]
        #Returns properties with this data sensitivity
        $DataSensitivity,
        [Parameter()]
        [string]
        #The language of labels, e.g fr
        $Locale,
        [Parameter()]
        [string]
        #A media bridge app's ID: manages the properties of the app's media objects instead (with the developer API key, see Set-HubSpotAuth), -ObjectType is then the media object type ID from Get-HubSpotMediaBridgeObjectDefinition
        $AppId
    )

    process {
        $Root = if($AppId){ "media-bridge/2026-09/$AppId/properties" }else{ 'crm/properties/2026-09' }
        if($Name){
            $Body = @{ inputs = @($Name | ForEach-Object { @{ name = $_ } }); archived = $Archived.IsPresent; dataSensitivity = if($DataSensitivity){ $DataSensitivity }else{ 'non_sensitive' } }
            (Invoke-HubSpotRestMethod -UseDeveloperApiKey:([bool]$AppId) -Uri "$Root/$ObjectType/batch/read" -Method Post -Query @{ locale = $Locale } -Body $Body).results
        }else{
            $Query = @{ dataSensitivity = $DataSensitivity; locale = $Locale }
            if($Archived){ $Query.archived = $true }
            (Invoke-HubSpotRestMethod -UseDeveloperApiKey:([bool]$AppId) -Uri "$Root/$ObjectType" -Query $Query).results
        }
    }
}
