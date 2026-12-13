function Start-HubSpotExport {
    <#
    .SYNOPSIS
        Exports records to a file
    .DESCRIPTION
        Starts exporting the records of an object type, optionally filtered, or the members of a list. The export runs in the background:
        Get-HubSpotExport -Status returns the file's download URL once it is COMPLETE. HubSpot runs one export at a time, and can't export a list in the first seconds after it is created.
    .OUTPUTS
        PSCustomObject. The export's id.
    .EXAMPLE
        $Export = Start-HubSpotExport -ObjectType contacts -Properties email, firstname
        do { Start-Sleep -Seconds 5; $Status = Get-HubSpotExport -ExportId $Export.id -Status } until($Status.status -eq 'COMPLETE')
        Invoke-WebRequest -Uri $Status.result -OutFile contacts.zip
    .EXAMPLE
        Start-HubSpotExport -ObjectType contacts -Properties email -Filter @{ propertyName = 'lifecyclestage'; operator = 'EQ'; value = 'customer' } -Format XLSX
    .EXAMPLE
        Start-HubSpotExport -ObjectType contacts -Properties email -ListId 12
    .LINK
        https://developers.hubspot.com/docs/api-reference/latest/crm/exports/guide
    #>
    [CmdletBinding(SupportsShouldProcess, DefaultParameterSetName = 'View')]
    param (
        [Parameter(Mandatory)]
        [string]
        #The object type, e.g contacts or 0-1
        $ObjectType,
        [Parameter(Mandatory)]
        [string[]]
        #The properties to export
        $Properties,
        [Parameter()]
        [string]
        #The export's name
        $Name = "PSHubSpot export $(Get-Date -Format 'yyyy-MM-dd HH:mm')",
        [Parameter()]
        [ValidateSet('CSV', 'XLS', 'XLSX')]
        [string]
        #The file format
        $Format = 'CSV',
        [Parameter()]
        [string]
        #The language of headers and values, e.g EN, DE or FR
        $Language = 'EN',
        [Parameter()]
        [string[]]
        #Associated object types to include, e.g companies
        $AssociatedObjectType = @(),
        [Parameter(ParameterSetName = 'View')]
        [hashtable[]]
        #Filters (propertyName, operator, value) that records must all match, as for Search-HubSpotObject
        $Filter,
        [Parameter(Mandatory, ParameterSetName = 'List')]
        [string]
        #Exports the members of this list instead
        $ListId
    )

    $Body = @{
        exportType                                        = if($ListId){ 'LIST' }else{ 'VIEW' }
        exportName                                        = $Name
        format                                            = $Format
        language                                          = $Language
        objectType                                        = $ObjectType
        objectProperties                                  = @($Properties)
        associatedObjectType                              = @($AssociatedObjectType)
        exportInternalValuesOptions                       = @('NAMES')
        includeLabeledAssociations                        = $false
        includePrimaryDisplayPropertyForAssociatedObjects = $false
        overrideAssociatedObjectsPerDefinitionPerRowLimit = $false
    }
    if($ListId){ $Body.listId = $ListId }
    if($Filter){ $Body.publicCrmSearchRequest = @{ filters = @($Filter); filterGroups = @(); sorts = @() } }

    if($PSCmdlet.ShouldProcess($ObjectType, 'Export')){
        Invoke-HubSpotRestMethod -Uri 'crm/exports/2026-09/export/async' -Method Post -Body $Body
    }
}
