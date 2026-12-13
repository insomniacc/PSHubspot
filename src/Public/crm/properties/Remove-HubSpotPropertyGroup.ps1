function Remove-HubSpotPropertyGroup {
    <#
    .SYNOPSIS
        Archives (deletes) a property group of a CRM object type
    .DESCRIPTION
        Archives an empty property group. Move or archive its properties first.
    .EXAMPLE
        Remove-HubSpotPropertyGroup -ObjectType contacts -Name integration
    .LINK
        https://developers.hubspot.com/docs/api-reference/latest/crm/properties/guide
    #>
    [CmdletBinding(SupportsShouldProcess, ConfirmImpact = 'High')]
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
        #A media bridge app's ID: manages the properties of the app's media objects instead (with the developer API key, see Set-HubSpotAuth), -ObjectType is then the media object type ID from Get-HubSpotMediaBridgeObjectDefinition
        $AppId
    )

    process {
        $Root = if($AppId){ "media-bridge/2026-09/$AppId/properties" }else{ 'crm/properties/2026-09' }
        if($PSCmdlet.ShouldProcess("$ObjectType property group $Name", 'Archive')){
            Invoke-HubSpotRestMethod -UseDeveloperApiKey:([bool]$AppId) -Uri "$Root/$ObjectType/groups/$Name" -Method Delete
        }
    }
}
