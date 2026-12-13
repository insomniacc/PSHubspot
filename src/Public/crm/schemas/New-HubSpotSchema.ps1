function New-HubSpotSchema {
    <#
    .SYNOPSIS
        Creates a custom object
    .DESCRIPTION
        Defines a custom object type with its properties. The new objectTypeId (e.g 2-123456) is then used as -ObjectType with the *-HubSpotObject commands.
    .OUTPUTS
        PSCustomObject. The new schema.
    .EXAMPLE
        $Properties = @{ name = 'vin'; label = 'VIN'; type = 'string'; fieldType = 'text'; hasUniqueValue = $true }, @{ name = 'model'; label = 'Model'; type = 'string'; fieldType = 'text' }
        New-HubSpotSchema -Name cars -SingularLabel Car -PluralLabel Cars -Properties $Properties -PrimaryDisplayProperty model -RequiredProperties vin -AssociatedObjects CONTACT
    .LINK
        https://developers.hubspot.com/docs/api-reference/latest/crm/objects/schemas/guide
    #>
    [CmdletBinding(SupportsShouldProcess)]
    param (
        [Parameter(Mandatory)]
        [string]
        #The object's internal name
        $Name,
        [Parameter(Mandatory)]
        [string]
        #The label for one record, e.g Car
        $SingularLabel,
        [Parameter(Mandatory)]
        [string]
        #The label for many records, e.g Cars
        $PluralLabel,
        [Parameter(Mandatory)]
        [object[]]
        #Property definitions, each with name, label, type and fieldType (see New-HubSpotProperty)
        $Properties,
        [Parameter()]
        [string]
        #The property shown as the record's name
        $PrimaryDisplayProperty,
        [Parameter()]
        [string[]]
        #Properties shown under the record's name
        $SecondaryDisplayProperties = @(),
        [Parameter()]
        [string[]]
        #Properties that must have a value when a record is created
        $RequiredProperties = @(),
        [Parameter()]
        [string[]]
        #Properties searched by text searches
        $SearchableProperties = @(),
        [Parameter()]
        [string[]]
        #Object types the object can be associated with, e.g CONTACT, COMPANY or an object type ID
        $AssociatedObjects = @(),
        [Parameter()]
        [string]
        #The object's description
        $Description,
        [Parameter()]
        [switch]
        #Allows sensitive data properties
        $AllowsSensitiveProperties,
        [Parameter()]
        [switch]
        #Allows records of this object to be associated with each other
        $AllowSameObjectAssociation
    )

    if($PSCmdlet.ShouldProcess($Name, 'Create custom object')){
        $Body = @{
            name                              = $Name
            labels                            = @{ singular = $SingularLabel; plural = $PluralLabel }
            properties                        = @($Properties)
            secondaryDisplayProperties        = @($SecondaryDisplayProperties)
            requiredProperties                = @($RequiredProperties)
            searchableProperties              = @($SearchableProperties)
            associatedObjects                 = @($AssociatedObjects)
            allowsSensitiveProperties         = $AllowsSensitiveProperties.IsPresent
            shouldCreateSameObjectAssociation = $AllowSameObjectAssociation.IsPresent
        }
        if($PrimaryDisplayProperty){ $Body.primaryDisplayProperty = $PrimaryDisplayProperty }
        if($Description){ $Body.description = $Description }
        Invoke-HubSpotRestMethod -Uri 'crm-object-schemas/2026-09/schemas' -Method Post -Body $Body
    }
}
