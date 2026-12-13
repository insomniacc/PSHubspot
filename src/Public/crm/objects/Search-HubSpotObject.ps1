function Search-HubSpotObject {
    <#
    .SYNOPSIS
        Searches CRM records of any object type
    .DESCRIPTION
        Searches records with filters, a text query and sorting, following pagination.
        -Filter takes filters that must all match. For OR conditions use -FilterGroups, a record matches if any group matches.
        HubSpot returns at most 10,000 results for one search.
        Object specific commands (e.g Search-HubSpotContact) use this as a template function.
    .OUTPUTS
        PSCustomObject. The matching records.
    .EXAMPLE
        Search-HubSpotObject -ObjectType contacts -Filter @{ propertyName = 'email'; operator = 'CONTAINS_TOKEN'; value = '*@example.com' }
        Returns contacts with an example.com email address
    .EXAMPLE
        Search-HubSpotObject -ObjectType deals -Filter @{ propertyName = 'amount'; operator = 'GT'; value = 1000 } -Sorts @{ propertyName = 'amount'; direction = 'DESCENDING' } -Properties dealname,amount -Limit 5
        Returns the five largest deals over 1000
    .EXAMPLE
        Search-HubSpotObject -ObjectType contacts -Query "maria"
        Searches the default text properties (e.g name, email, phone) for 'maria'
    .LINK
        https://developers.hubspot.com/docs/api-reference/latest/crm/search-the-crm
    #>
    [CmdletBinding()]
    param (
        [Parameter(Mandatory)]
        [string]
        #The object type name (e.g contacts) or ID (e.g 0-1, or 2-123456 for a custom object)
        $ObjectType,
        [Parameter()]
        [object[]]
        #Filters that must all match, e.g @{ propertyName = 'firstname'; operator = 'EQ'; value = 'Maria' }. Operators: EQ, NEQ, LT, LTE, GT, GTE, BETWEEN (value and highValue), IN, NOT_IN (values), HAS_PROPERTY, NOT_HAS_PROPERTY, CONTAINS_TOKEN, NOT_CONTAINS_TOKEN
        $Filter,
        [Parameter()]
        [object[]]
        #Groups of filters, a record matches if all filters in any group match, e.g @{ filters = @(...) }, @{ filters = @(...) }
        $FilterGroups,
        [Parameter()]
        [string]
        #Text to search for in the object's default searchable properties
        $Query,
        [Parameter()]
        [object[]]
        #Sort order, e.g @{ propertyName = 'createdate'; direction = 'DESCENDING' }
        $Sorts,
        [Parameter()]
        [string[]]
        #Properties to return, by default HubSpot returns a small set of default properties
        $Properties,
        [Parameter()]
        [ValidateRange(0, [int]::MaxValue)]
        [int]
        #The maximum number of records to return, 0 returns all
        $Limit = 0
    )

    $Groups = @($FilterGroups | Where-Object { $_ })
    if($Filter){ $Groups += @{ filters = @($Filter) } }

    $Body = [ordered]@{
        filterGroups = $Groups
        sorts        = @($Sorts | Where-Object { $_ })
        properties   = @($Properties | Where-Object { $_ })
        #? 200 is the largest page size HubSpot allows for searches
        limit        = if($Limit -gt 0 -and $Limit -lt 200){ $Limit }else{ 200 }
    }
    if($Query){ $Body.query = $Query }

    Invoke-HubSpotRestMethod -Uri "crm/objects/2026-09/$ObjectType/search" -Method Post -Body $Body -Paginate -Limit $Limit
}
