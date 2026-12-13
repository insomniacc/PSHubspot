function Get-HubSpotPropertyGroup {
    <#
    .SYNOPSIS
        Retrieves the property groups of a CRM object type
    .DESCRIPTION
        Returns every property group of the object type, or the named group.
    .OUTPUTS
        PSCustomObject. name, label, displayOrder and archived.
    .EXAMPLE
        Get-HubSpotPropertyGroup -ObjectType contacts
    .EXAMPLE
        Get-HubSpotPropertyGroup -ObjectType deals -Name dealinformation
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
        [Alias('groupName')]
        [string]
        #The group name, by default all groups are returned
        $Name,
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
            Invoke-HubSpotRestMethod -UseDeveloperApiKey:([bool]$AppId) -Uri "$Root/$ObjectType/groups/$Name" -Query @{ locale = $Locale }
        }else{
            (Invoke-HubSpotRestMethod -UseDeveloperApiKey:([bool]$AppId) -Uri "$Root/$ObjectType/groups" -Query @{ locale = $Locale }).results
        }
    }
}
