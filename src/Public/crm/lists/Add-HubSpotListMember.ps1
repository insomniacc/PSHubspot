function Add-HubSpotListMember {
    <#
    .SYNOPSIS
        Adds records to a MANUAL or SNAPSHOT list
    .DESCRIPTION
        Adds records to a list, in one call for everything piped in. -RemoveRecordId removes records in the same call. -SourceListId adds every member of another list instead.
    .OUTPUTS
        PSCustomObject. recordsIdsAdded, recordIdsRemoved and recordIdsMissing (records that don't exist).
    .EXAMPLE
        Add-HubSpotListMember -ListId 12 -RecordId 51, 52
    .EXAMPLE
        Search-HubSpotContact -Query 'example.com' | Add-HubSpotListMember -ListId 12
    .EXAMPLE
        Add-HubSpotListMember -ListId 12 -RecordId 51 -RemoveRecordId 52
    .EXAMPLE
        Add-HubSpotListMember -ListId 12 -SourceListId 9
    .LINK
        https://developers.hubspot.com/docs/api-reference/latest/crm/lists/guide
    #>
    [CmdletBinding(SupportsShouldProcess, DefaultParameterSetName = 'Record')]
    param (
        [Parameter(Mandatory)]
        [string]
        #The list's ID
        $ListId,
        [Parameter(Mandatory, ParameterSetName = 'Record', ValueFromPipelineByPropertyName)]
        [Alias('id')]
        [string[]]
        #The IDs of the records to add
        $RecordId,
        [Parameter(ParameterSetName = 'Record')]
        [string[]]
        #The IDs of records to remove in the same call
        $RemoveRecordId,
        [Parameter(Mandatory, ParameterSetName = 'List')]
        [string]
        #The ID of a list whose members are added
        $SourceListId
    )

    begin {
        $Ids = [System.Collections.Generic.List[string]]::new()
    }

    process {
        $RecordId | ForEach-Object { $Ids.Add($_) }
    }

    end {
        if($SourceListId){
            if($PSCmdlet.ShouldProcess("list $ListId", "Add the members of list $SourceListId")){
                Invoke-HubSpotRestMethod -Uri "crm/lists/2026-09/$ListId/memberships/add-from/$SourceListId" -Method Put
            }
        }elseif($RemoveRecordId -and $PSCmdlet.ShouldProcess("list $ListId", "Add $($Ids.Count) and remove $(@($RemoveRecordId).Count) records")){
            Invoke-HubSpotRestMethod -Uri "crm/lists/2026-09/$ListId/memberships/add-and-remove" -Method Put -Body @{ recordIdsToAdd = $Ids.ToArray(); recordIdsToRemove = @($RemoveRecordId) }
        }elseif($Ids.Count -and $PSCmdlet.ShouldProcess("list $ListId", "Add $($Ids.Count) records")){
            Invoke-HubSpotRestMethod -Uri "crm/lists/2026-09/$ListId/memberships/add" -Method Put -Body (ConvertTo-Json -InputObject @($Ids) -Compress)
        }
    }
}
