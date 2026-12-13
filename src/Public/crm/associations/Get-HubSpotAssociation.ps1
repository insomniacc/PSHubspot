function Get-HubSpotAssociation {
    <#
    .SYNOPSIS
        Retrieves the records associated with a CRM record
    .DESCRIPTION
        Returns the IDs of the records of -ToObjectType associated with a record, with the association types (labels) between them, following pagination.
        For many records at once use Invoke-HubSpotAssociationBatch -Action Read.
    .OUTPUTS
        PSCustomObject. toObjectId and associationTypes for each associated record.
    .EXAMPLE
        Get-HubSpotAssociation -ObjectType contacts -Id 51 -ToObjectType companies
    .EXAMPLE
        Get-HubSpotDeal -Id 7 | Get-HubSpotAssociation -ObjectType deals -ToObjectType contacts | Get-HubSpotContact -Properties email
        Returns the email address of every contact associated with deal 7
    .LINK
        https://developers.hubspot.com/docs/api-reference/latest/crm/associations/associate-records/guide
    #>
    [CmdletBinding()]
    param (
        [Parameter(Mandatory)]
        [string]
        #The object type of the record, e.g contacts
        $ObjectType,
        [Parameter(Mandatory, ValueFromPipelineByPropertyName)]
        [string]
        #The record ID
        $Id,
        [Parameter(Mandatory)]
        [string]
        #The object type of the associated records, e.g companies
        $ToObjectType,
        [Parameter()]
        [ValidateRange(0, [int]::MaxValue)]
        [int]
        #The maximum number of associated records to return, 0 returns all
        $Limit = 0
    )

    process {
        #? 500 is the largest page size HubSpot allows here
        $PageSize = if($Limit -gt 0 -and $Limit -lt 500){ $Limit }else{ 500 }
        Invoke-HubSpotRestMethod -Uri "crm/objects/2026-09/$ObjectType/$Id/associations/$ToObjectType" -Query @{ limit = $PageSize } -Paginate -Limit $Limit |
            #? An 'id' property lets the results be piped into commands such as Get-HubSpotContact
            Select-Object -Property *, @{ Name = 'id'; Expression = { "$($_.toObjectId)" } }
    }
}
