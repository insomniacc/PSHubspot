function Get-HubSpotList {
    <#
    .SYNOPSIS
        Retrieves or searches lists (segments)
    .DESCRIPTION
        Searches lists by name, object type and processing type, or returns lists by ID or by name.
        Searches return list properties (e.g hs_list_size) but no filters; use -ListId or -Name with -IncludeFilters for a list's filters.
    .OUTPUTS
        PSCustomObject. The lists, with listId, name, objectTypeId, processingType and, from searches, additionalProperties.
    .EXAMPLE
        Get-HubSpotList -Query 'newsletter' -ObjectTypeId 0-1
    .EXAMPLE
        Get-HubSpotList -ListId 12, 13 -IncludeFilters
    .EXAMPLE
        Get-HubSpotList -Name 'VIP customers' -ObjectTypeId 0-1
    .LINK
        https://developers.hubspot.com/docs/api-reference/latest/crm/lists/guide
    #>
    [CmdletBinding(DefaultParameterSetName = 'Search')]
    param (
        [Parameter(ParameterSetName = 'Search', Position = 0)]
        [string]
        #Text to find in list names, by default all lists are returned
        $Query,
        [Parameter(ParameterSetName = 'Search')]
        [Parameter(Mandatory, ParameterSetName = 'Name')]
        [string]
        #The object type ID of the lists' records, e.g 0-1 for contacts or 0-2 for companies
        $ObjectTypeId,
        [Parameter(ParameterSetName = 'Search')]
        [ValidateSet('MANUAL', 'DYNAMIC', 'SNAPSHOT')]
        [string[]]
        #Only returns lists with these processing types
        $ProcessingType = @(),
        [Parameter(ParameterSetName = 'Search')]
        [string[]]
        #List properties to return besides hs_list_size, hs_last_record_added_at, hs_last_record_removed_at, hs_folder_name and hs_list_reference_count
        $AdditionalProperties = @(),
        [Parameter(ParameterSetName = 'Search')]
        [int]
        #The maximum number of lists to return
        $Limit = 0,
        [Parameter(Mandatory, ParameterSetName = 'Id', ValueFromPipelineByPropertyName)]
        [string[]]
        #The lists' IDs
        $ListId,
        [Parameter(Mandatory, ParameterSetName = 'Name')]
        [string]
        #The list's exact name
        $Name,
        [Parameter(ParameterSetName = 'Id')]
        [Parameter(ParameterSetName = 'Name')]
        [switch]
        #Includes the lists' filter definitions
        $IncludeFilters
    )

    process {
        switch($PSCmdlet.ParameterSetName){
            'Id' {
                (Invoke-HubSpotRestMethod -Uri 'crm/lists/2026-09' -Query @{ listIds = @($ListId); includeFilters = $IncludeFilters.IsPresent }).lists
            }
            'Name' {
                (Invoke-HubSpotRestMethod -Uri "crm/lists/2026-09/object-type-id/$ObjectTypeId/name/$([uri]::EscapeDataString($Name))" -Query @{ includeFilters = $IncludeFilters.IsPresent }).list
            }
            'Search' {
                # Search pages by offset rather than the usual paging.next.after cursor
                $Body = @{ query = $Query; processingTypes = @($ProcessingType); additionalProperties = @($AdditionalProperties); listIds = @(); offset = 0; count = 500 }
                if($ObjectTypeId){ $Body.objectTypeId = $ObjectTypeId }
                $Count = 0
                do {
                    $Response = Invoke-HubSpotRestMethod -Uri 'crm/lists/2026-09/search' -Method Post -Body $Body
                    foreach($List in $Response.lists){
                        $List
                        $Count++
                        if($Limit -and $Count -ge $Limit){ return }
                    }
                    $Body.offset = $Response.offset
                } while($Response.hasMore)
            }
        }
    }
}
