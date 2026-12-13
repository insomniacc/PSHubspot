function Get-HubSpotListMember {
    <#
    .SYNOPSIS
        Retrieves the members of a list
    .DESCRIPTION
        Returns the IDs of a list's records with when they joined, ordered by record ID or, with -JoinOrder, by when they joined.
        Pipe them into the object commands to get the records, e.g Get-HubSpotContact.
        HubSpot updates the join order a few seconds after records are added, so -JoinOrder can miss records that were just added.
    .OUTPUTS
        PSCustomObject. Members with recordId, membershipTimestamp and id (the record ID, for piping).
    .EXAMPLE
        Get-HubSpotListMember -ListId 12 | Get-HubSpotContact -Properties email
    .EXAMPLE
        Get-HubSpotListMember -ListId 12 -JoinOrder -Limit 10
    .LINK
        https://developers.hubspot.com/docs/api-reference/latest/crm/lists/guide
    #>
    [CmdletBinding()]
    param (
        [Parameter(Mandatory, ValueFromPipelineByPropertyName)]
        [string]
        #The list's ID
        $ListId,
        [Parameter()]
        [switch]
        #Orders members by when they joined the list
        $JoinOrder,
        [Parameter()]
        [int]
        #The maximum number of members to return
        $Limit = 0
    )

    process {
        $Uri = "crm/lists/2026-09/$ListId/memberships" + $(if($JoinOrder){ '/join-order' })
        Invoke-HubSpotRestMethod -Uri $Uri -Query @{ limit = 250 } -Paginate -Limit $Limit |
            Select-Object -Property *, @{ Name = 'id'; Expression = { "$($_.recordId)" } }
    }
}
