function Set-HubSpotSchema {
    <#
    .SYNOPSIS
        Updates a custom object's definition
    .DESCRIPTION
        Changes the labels, description or display, required and searchable properties of a custom object. Only the given settings change, an empty -Description clears it.
        Use New-HubSpotProperty / Set-HubSpotProperty to change the object's properties.
    .OUTPUTS
        PSCustomObject. The updated object definition.
    .EXAMPLE
        Set-HubSpotSchema -ObjectType 2-123456 -PluralLabel 'Vehicles' -SingularLabel 'Vehicle'
    .LINK
        https://developers.hubspot.com/docs/api-reference/latest/crm/objects/schemas/guide
    #>
    [CmdletBinding(SupportsShouldProcess)]
    param (
        [Parameter(Mandatory, ValueFromPipelineByPropertyName)]
        [Alias('objectTypeId')]
        [string]
        #The object type ID (e.g 2-123456) or fully qualified name
        $ObjectType,
        [Parameter()]
        [string]
        #The label for one record
        $SingularLabel,
        [Parameter()]
        [string]
        #The label for many records
        $PluralLabel,
        [Parameter()]
        [string]
        #The description, an empty string clears it
        $Description,
        [Parameter()]
        [string]
        #The property shown as the record's name
        $PrimaryDisplayProperty,
        [Parameter()]
        [string[]]
        #Properties shown under the record's name
        $SecondaryDisplayProperties,
        [Parameter()]
        [string[]]
        #Properties that must have a value when a record is created
        $RequiredProperties,
        [Parameter()]
        [string[]]
        #Properties searched by text searches
        $SearchableProperties,
        [Parameter()]
        [string]
        #A media bridge app's ID: updates one of the app's media object schemas instead (with the developer API key, see Set-HubSpotAuth)
        $AppId
    )

    process {
        $Body = @{ clearDescription = $PSBoundParameters.ContainsKey('Description') -and -not $Description }
        if($SingularLabel -or $PluralLabel){
            $Body.labels = @{}
            if($SingularLabel){ $Body.labels.singular = $SingularLabel }
            if($PluralLabel){ $Body.labels.plural = $PluralLabel }
        }
        if($Description){ $Body.description = $Description }
        if($PrimaryDisplayProperty){ $Body.primaryDisplayProperty = $PrimaryDisplayProperty }
        foreach($Name in 'SecondaryDisplayProperties', 'RequiredProperties', 'SearchableProperties'){
            if($PSBoundParameters.ContainsKey($Name)){ $Body[$Name.Substring(0, 1).ToLower() + $Name.Substring(1)] = @($PSBoundParameters[$Name]) }
        }

        if($PSCmdlet.ShouldProcess($ObjectType, 'Update custom object')){
            $Uri = if($AppId){ "media-bridge/2026-09/$AppId/schemas/$ObjectType" }else{ "crm-object-schemas/2026-09/schemas/$ObjectType" }
            Invoke-HubSpotRestMethod -Uri $Uri -Method Patch -Body $Body -UseDeveloperApiKey:([bool]$AppId)
        }
    }
}
