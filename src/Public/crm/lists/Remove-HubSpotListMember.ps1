function Remove-HubSpotListMember {
    <#
    .SYNOPSIS
        Removes records from a MANUAL or SNAPSHOT list
    .DESCRIPTION
        Removes records from a list, in one call for everything piped in, or every record with -All.
    .OUTPUTS
        PSCustomObject. recordIdsRemoved and recordIdsMissing (records that aren't members), unless -All is used.
    .EXAMPLE
        Remove-HubSpotListMember -ListId 12 -RecordId 51
    .EXAMPLE
        Remove-HubSpotListMember -ListId 12 -All
    .LINK
        https://developers.hubspot.com/docs/api-reference/latest/crm/lists/guide
    #>
    [CmdletBinding(SupportsShouldProcess, ConfirmImpact = 'High', DefaultParameterSetName = 'Record')]
    param (
        [Parameter(Mandatory)]
        [string]
        #The list's ID
        $ListId,
        [Parameter(Mandatory, ParameterSetName = 'Record', ValueFromPipelineByPropertyName)]
        [Alias('id')]
        [string[]]
        #The IDs of the records to remove
        $RecordId,
        [Parameter(Mandatory, ParameterSetName = 'All')]
        [switch]
        #Removes every member of the list
        $All
    )

    begin {
        $Ids = [System.Collections.Generic.List[string]]::new()
    }

    process {
        $RecordId | ForEach-Object { $Ids.Add($_) }
    }

    end {
        if($All){
            if($PSCmdlet.ShouldProcess("list $ListId", 'Remove all members')){
                Invoke-HubSpotRestMethod -Uri "crm/lists/2026-09/$ListId/memberships" -Method Delete
            }
        }elseif($Ids.Count -and $PSCmdlet.ShouldProcess("list $ListId", "Remove $($Ids.Count) records")){
            Invoke-HubSpotRestMethod -Uri "crm/lists/2026-09/$ListId/memberships/remove" -Method Put -Body (ConvertTo-Json -InputObject @($Ids) -Compress)
        }
    }
}
