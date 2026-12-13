function Remove-HubSpotProperty {
    <#
    .SYNOPSIS
        Archives (deletes) custom properties of a CRM object type
    .DESCRIPTION
        Archives the properties in one batch call. Archived properties can be restored in HubSpot for 90 days, and their names cannot be reused until then.
    .EXAMPLE
        Remove-HubSpotProperty -ObjectType contacts -Name favourite_colour
    .EXAMPLE
        Get-HubSpotProperty -ObjectType contacts | Where-Object name -like 'test_*' | Remove-HubSpotProperty -ObjectType contacts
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
        [string[]]
        #The property names
        $Name,
        [Parameter()]
        [string]
        #A media bridge app's ID: manages the properties of the app's media objects instead (with the developer API key, see Set-HubSpotAuth), -ObjectType is then the media object type ID from Get-HubSpotMediaBridgeObjectDefinition
        $AppId
    )

    begin {
        $Root = if($AppId){ "media-bridge/2026-09/$AppId/properties" }else{ 'crm/properties/2026-09' }
        $Names = [System.Collections.Generic.List[string]]::new()
    }
    process {
        foreach($PropertyName in $Name){
            if($PSCmdlet.ShouldProcess("$ObjectType property $PropertyName", 'Archive')){ $Names.Add($PropertyName) }
        }
    }
    end {
        if($Names.Count){
            Invoke-HubSpotRestMethod -UseDeveloperApiKey:([bool]$AppId) -Uri "$Root/$ObjectType/batch/archive" -Method Post -Body @{ inputs = @($Names | ForEach-Object { @{ name = $_ } }) }
        }
    }
}
