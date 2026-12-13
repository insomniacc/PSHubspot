function New-HubSpotProperty {
    <#
    .SYNOPSIS
        Creates a custom property on a CRM object type
    .DESCRIPTION
        Creates one property from the parameters, or many in one batch call from -Definition.
        Valid -Type and -FieldType pairs: string with text, textarea, phonenumber, html or file; number with number or calculation_equation; enumeration with select, radio, checkbox or booleancheckbox; bool with booleancheckbox; date or datetime with date.
    .OUTPUTS
        PSCustomObject. The new property definitions.
    .EXAMPLE
        New-HubSpotProperty -ObjectType contacts -Name 'favourite_colour' -Label 'Favourite colour' -Type enumeration -FieldType select -GroupName contactinformation -Options @{ label = 'Red'; value = 'red' }, @{ label = 'Blue'; value = 'blue' }
    .EXAMPLE
        New-HubSpotProperty -ObjectType deals -Name 'contract_ref' -Label 'Contract reference' -Type string -FieldType text -GroupName dealinformation -Settings @{ hasUniqueValue = $true }
        Creates a unique property, which can then be used with -IdProperty
    .EXAMPLE
        @{ name = 'p1'; label = 'P1'; type = 'string'; fieldType = 'text'; groupName = 'contactinformation' }, @{ name = 'p2'; label = 'P2'; type = 'number'; fieldType = 'number'; groupName = 'contactinformation' } | New-HubSpotProperty -ObjectType contacts
        Creates properties in one batch call
    .LINK
        https://developers.hubspot.com/docs/api-reference/latest/crm/properties/guide
    #>
    [CmdletBinding(SupportsShouldProcess, DefaultParameterSetName = 'Single')]
    param (
        [Parameter(Mandatory)]
        [string]
        #The object type name (e.g contacts) or ID (e.g 0-1, or 2-123456 for a custom object)
        $ObjectType,
        [Parameter(Mandatory, ParameterSetName = 'Single')]
        [string]
        #The internal name, lower case letters, numbers and underscores
        $Name,
        [Parameter(Mandatory, ParameterSetName = 'Single')]
        [string]
        #The label shown in HubSpot
        $Label,
        [Parameter(Mandatory, ParameterSetName = 'Single')]
        [ValidateSet('string', 'number', 'enumeration', 'bool', 'date', 'datetime', 'phone_number')]
        [string]
        #The data type
        $Type,
        [Parameter(Mandatory, ParameterSetName = 'Single')]
        [ValidateSet('text', 'textarea', 'html', 'phonenumber', 'file', 'number', 'calculation_equation', 'select', 'radio', 'checkbox', 'booleancheckbox', 'date')]
        [string]
        #How the property is shown and edited in HubSpot
        $FieldType,
        [Parameter(Mandatory, ParameterSetName = 'Single')]
        [string]
        #The property group, see Get-HubSpotPropertyGroup
        $GroupName,
        [Parameter(ParameterSetName = 'Single')]
        [object[]]
        #Options for enumeration properties, e.g @{ label = 'Red'; value = 'red' }
        $Options,
        [Parameter(ParameterSetName = 'Single')]
        [string]
        #The property description
        $Description,
        [Parameter(ParameterSetName = 'Single')]
        [hashtable]
        #Any other settings of the property, e.g @{ hasUniqueValue = $true; formField = $true }
        $Settings,
        [Parameter(Mandatory, ParameterSetName = 'Batch', ValueFromPipeline)]
        [hashtable[]]
        #Property definitions to create in one batch, each with name, label, type, fieldType and groupName
        $Definition,
        [Parameter()]
        [string]
        #A media bridge app's ID: manages the properties of the app's media objects instead (with the developer API key, see Set-HubSpotAuth), -ObjectType is then the media object type ID from Get-HubSpotMediaBridgeObjectDefinition
        $AppId
    )

    begin {
        $Root = if($AppId){ "media-bridge/2026-09/$AppId/properties" }else{ 'crm/properties/2026-09' }
        $Batch = [System.Collections.Generic.List[object]]::new()
    }
    process {
        if($PSCmdlet.ParameterSetName -eq 'Batch'){
            $Batch.AddRange($Definition)
            return
        }
        if($PSCmdlet.ShouldProcess("$ObjectType property $Name", 'Create')){
            $Body = @{ name = $Name; label = $Label; type = $Type; fieldType = $FieldType; groupName = $GroupName }
            if($Description){ $Body.description = $Description }
            if($Options){ $Body.options = @($Options) }
            if($Settings){ foreach($Key in $Settings.Keys){ $Body[$Key] = $Settings[$Key] } }
            Invoke-HubSpotRestMethod -UseDeveloperApiKey:([bool]$AppId) -Uri "$Root/$ObjectType" -Method Post -Body $Body
        }
    }
    end {
        if($Batch.Count -and $PSCmdlet.ShouldProcess("$($Batch.Count) $ObjectType properties", 'Create')){
            (Invoke-HubSpotRestMethod -UseDeveloperApiKey:([bool]$AppId) -Uri "$Root/$ObjectType/batch/create" -Method Post -Body @{ inputs = $Batch.ToArray() }).results
        }
    }
}
