function Set-HubSpotProperty {
    <#
    .SYNOPSIS
        Updates a property definition of a CRM object type
    .DESCRIPTION
        Updates the label, description, group, options or any other setting of a property. Only the given settings change.
        -Options replaces all the options of an enumeration property.
    .OUTPUTS
        PSCustomObject. The updated property definition.
    .EXAMPLE
        Set-HubSpotProperty -ObjectType contacts -Name favourite_colour -Label 'Favourite color'
    .EXAMPLE
        Set-HubSpotProperty -ObjectType contacts -Name favourite_colour -Options @{ label = 'Red'; value = 'red' }, @{ label = 'Green'; value = 'green' }
    .LINK
        https://developers.hubspot.com/docs/api-reference/latest/crm/properties/guide
    #>
    [CmdletBinding(SupportsShouldProcess)]
    param (
        [Parameter(Mandatory)]
        [string]
        #The object type name (e.g contacts) or ID (e.g 0-1, or 2-123456 for a custom object)
        $ObjectType,
        [Parameter(Mandatory, ValueFromPipelineByPropertyName)]
        [string]
        #The property name
        $Name,
        [Parameter()]
        [string]
        #The label shown in HubSpot
        $Label,
        [Parameter()]
        [string]
        #The property description
        $Description,
        [Parameter()]
        [string]
        #The property group to move the property to
        $GroupName,
        [Parameter()]
        [object[]]
        #Replaces the options of an enumeration property, e.g @{ label = 'Red'; value = 'red' }
        $Options,
        [Parameter()]
        [hashtable]
        #Any other settings to change, e.g @{ hidden = $true }
        $Settings,
        [Parameter()]
        [string]
        #A media bridge app's ID: manages the properties of the app's media objects instead (with the developer API key, see Set-HubSpotAuth), -ObjectType is then the media object type ID from Get-HubSpotMediaBridgeObjectDefinition
        $AppId
    )

    process {
        $Root = if($AppId){ "media-bridge/2026-09/$AppId/properties" }else{ 'crm/properties/2026-09' }
        $Body = @{}
        if($Label){ $Body.label = $Label }
        if($PSBoundParameters.ContainsKey('Description')){ $Body.description = $Description }
        if($GroupName){ $Body.groupName = $GroupName }
        if($Options){ $Body.options = @($Options) }
        if($Settings){ foreach($Key in $Settings.Keys){ $Body[$Key] = $Settings[$Key] } }

        if($PSCmdlet.ShouldProcess("$ObjectType property $Name", 'Update')){
            Invoke-HubSpotRestMethod -UseDeveloperApiKey:([bool]$AppId) -Uri "$Root/$ObjectType/$Name" -Method Patch -Body $Body
        }
    }
}
