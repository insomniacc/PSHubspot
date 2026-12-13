function New-HubSpotPropertyGroup {
    <#
    .SYNOPSIS
        Creates a property group on a CRM object type
    .OUTPUTS
        PSCustomObject. The new group.
    .DESCRIPTION
        Creates a group that properties can be organised in.
    .EXAMPLE
        New-HubSpotPropertyGroup -ObjectType contacts -Name 'integration' -Label 'Integration'
    .LINK
        https://developers.hubspot.com/docs/api-reference/latest/crm/properties/guide
    #>
    [CmdletBinding(SupportsShouldProcess)]
    param (
        [Parameter(Mandatory)]
        [string]
        #The object type name (e.g contacts) or ID (e.g 0-1, or 2-123456 for a custom object)
        $ObjectType,
        [Parameter(Mandatory)]
        [string]
        #The internal name, lower case letters, numbers and underscores
        $Name,
        [Parameter(Mandatory)]
        [string]
        #The label shown in HubSpot
        $Label,
        [Parameter()]
        [int]
        #The position of the group, -1 puts it last
        $DisplayOrder = -1,
        [Parameter()]
        [string]
        #A media bridge app's ID: manages the properties of the app's media objects instead (with the developer API key, see Set-HubSpotAuth), -ObjectType is then the media object type ID from Get-HubSpotMediaBridgeObjectDefinition
        $AppId
    )

    $Root = if($AppId){ "media-bridge/2026-09/$AppId/properties" }else{ 'crm/properties/2026-09' }
    if($PSCmdlet.ShouldProcess("$ObjectType property group $Name", 'Create')){
        Invoke-HubSpotRestMethod -UseDeveloperApiKey:([bool]$AppId) -Uri "$Root/$ObjectType/groups" -Method Post -Body @{ name = $Name; label = $Label; displayOrder = $DisplayOrder }
    }
}
