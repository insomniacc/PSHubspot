function Remove-HubSpotAssociation {
    <#
    .SYNOPSIS
        Removes the associations between two CRM records
    .DESCRIPTION
        Removes every association (all labels) between the two records. To remove only some labels use Invoke-HubSpotAssociationBatch -Action ArchiveLabels.
    .EXAMPLE
        Remove-HubSpotAssociation -ObjectType contacts -Id 51 -ToObjectType companies -ToId 1001
    .LINK
        https://developers.hubspot.com/docs/api-reference/latest/crm/associations/associate-records/guide
    #>
    [CmdletBinding(SupportsShouldProcess, ConfirmImpact = 'High')]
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
        #The object type of the associated record, e.g companies
        $ToObjectType,
        [Parameter(Mandatory)]
        [string]
        #The ID of the associated record
        $ToId
    )

    process {
        if($PSCmdlet.ShouldProcess("$ObjectType $Id", "Remove associations with $ToObjectType $ToId")){
            Invoke-HubSpotRestMethod -Uri "crm/objects/2026-09/$ObjectType/$Id/associations/$ToObjectType/$ToId" -Method Delete
        }
    }
}
