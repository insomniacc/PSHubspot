function Get-HubSpotListMembership {
    <#
    .SYNOPSIS
        Retrieves the lists records are members of
    .DESCRIPTION
        Returns, for each record, the lists it is a member of, in one batch call for everything piped in.
    .OUTPUTS
        PSCustomObject. One per record, with objectTypeId, recordId and recordListMemberships (listId, firstAddedTimestamp, lastAddedTimestamp).
    .EXAMPLE
        Get-HubSpotListMembership -ObjectTypeId 0-1 -RecordId 51
    .EXAMPLE
        Get-HubSpotContact -Limit 10 | Get-HubSpotListMembership -ObjectTypeId 0-1
    .LINK
        https://developers.hubspot.com/docs/api-reference/latest/crm/lists/guide
    #>
    [CmdletBinding()]
    param (
        [Parameter(Mandatory)]
        [string]
        #The object type ID of the records, e.g 0-1 for contacts
        $ObjectTypeId,
        [Parameter(Mandatory, ValueFromPipelineByPropertyName)]
        [Alias('id')]
        [string[]]
        #The records' IDs
        $RecordId
    )

    begin {
        $Inputs = [System.Collections.Generic.List[hashtable]]::new()
    }

    process {
        $RecordId | ForEach-Object { $Inputs.Add(@{ objectTypeId = $ObjectTypeId; recordId = $_ }) }
    }

    end {
        if($Inputs.Count){
            (Invoke-HubSpotRestMethod -Uri 'crm/lists/2026-09/records/memberships/batch/read' -Method Post -Body @{ inputs = $Inputs.ToArray() }).results
        }
    }
}
