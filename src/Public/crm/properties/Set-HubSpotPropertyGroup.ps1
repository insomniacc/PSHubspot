function Set-HubSpotPropertyGroup {
    <#
    .SYNOPSIS
        Updates a property group of a CRM object type
    .DESCRIPTION
        Changes the label or position of a property group.
    .OUTPUTS
        PSCustomObject. The updated group.
    .EXAMPLE
        Set-HubSpotPropertyGroup -ObjectType contacts -Name integration -Label 'Integration data'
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
        #The group name
        $Name,
        [Parameter()]
        [string]
        #The new label
        $Label,
        [Parameter()]
        [int]
        #The new position, -1 puts it last
        $DisplayOrder,
        [Parameter()]
        [string]
        #A media bridge app's ID: manages the properties of the app's media objects instead (with the developer API key, see Set-HubSpotAuth), -ObjectType is then the media object type ID from Get-HubSpotMediaBridgeObjectDefinition
        $AppId
    )

    process {
        $Root = if($AppId){ "media-bridge/2026-09/$AppId/properties" }else{ 'crm/properties/2026-09' }
        $Body = @{}
        if($Label){ $Body.label = $Label }
        if($PSBoundParameters.ContainsKey('DisplayOrder')){ $Body.displayOrder = $DisplayOrder }
        if($PSCmdlet.ShouldProcess("$ObjectType property group $Name", 'Update')){
            Invoke-HubSpotRestMethod -UseDeveloperApiKey:([bool]$AppId) -Uri "$Root/$ObjectType/groups/$Name" -Method Patch -Body $Body
        }
    }
}
