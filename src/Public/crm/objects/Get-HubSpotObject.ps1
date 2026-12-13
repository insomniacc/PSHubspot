function Get-HubSpotObject {
    <#
    .SYNOPSIS
        Retrieves CRM records of any object type
    .DESCRIPTION
        Gets a record by ID (or by a unique property with -IdProperty), or lists records of the object type, following pagination.
        Object specific commands (e.g Get-HubSpotContact) use this as a template function.
    .OUTPUTS
        PSCustomObject. The records, with the requested properties under 'properties'.
    .EXAMPLE
        Get-HubSpotObject -ObjectType contacts -Limit 10 -Properties email,firstname
        Returns 10 contacts with their email and first name
    .EXAMPLE
        Get-HubSpotObject -ObjectType contacts -Id "maria@example.com" -IdProperty email
        Returns a contact by its email address
    .EXAMPLE
        Get-HubSpotObject -ObjectType "2-123456" -Id 42 -Associations contacts
        Returns a custom object record and the IDs of its associated contacts
    .LINK
        https://developers.hubspot.com/docs/api-reference/latest/crm/understanding-the-crm
    #>
    [CmdletBinding(DefaultParameterSetName = 'List')]
    param (
        [Parameter(Mandatory)]
        [string]
        #The object type name (e.g contacts) or ID (e.g 0-1, or 2-123456 for a custom object)
        $ObjectType,
        [Parameter(Mandatory, ParameterSetName = 'Id', ValueFromPipelineByPropertyName)]
        [string]
        #The record ID, or the value of the -IdProperty property
        $Id,
        [Parameter(ParameterSetName = 'Id')]
        [string]
        #A unique property to find the record by instead of its ID, e.g email
        $IdProperty,
        [Parameter()]
        [string[]]
        #Properties to return, by default HubSpot returns a small set of default properties
        $Properties,
        [Parameter()]
        [string[]]
        #Properties to return with their history of values
        $PropertiesWithHistory,
        [Parameter()]
        [string[]]
        #Object types to return the IDs of associated records for, e.g contacts,companies
        $Associations,
        [Parameter()]
        [switch]
        #Returns archived (deleted) records only
        $Archived,
        [Parameter(ParameterSetName = 'List')]
        [ValidateRange(0, [int]::MaxValue)]
        [int]
        #The maximum number of records to return, 0 returns all
        $Limit = 0
    )

    process {
        $Query = [ordered]@{
            properties            = $Properties
            propertiesWithHistory = $PropertiesWithHistory
            associations          = $Associations
        }
        if($Archived){ $Query.archived = $true }

        if($PSCmdlet.ParameterSetName -eq 'Id'){
            $Query.idProperty = $IdProperty
            Invoke-HubSpotRestMethod -Uri "crm/objects/2026-09/$ObjectType/$([uri]::EscapeDataString($Id))" -Query $Query
        }else{
            #? 100 is the largest page size HubSpot allows for lists
            $Query.limit = if($Limit -gt 0 -and $Limit -lt 100){ $Limit }else{ 100 }
            Invoke-HubSpotRestMethod -Uri "crm/objects/2026-09/$ObjectType" -Query $Query -Paginate -Limit $Limit
        }
    }
}
