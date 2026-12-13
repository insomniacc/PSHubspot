function Merge-HubSpotObject {
    <#
    .SYNOPSIS
        Merges two CRM records of the same object type
    .DESCRIPTION
        Merges -MergeId into -PrimaryId. The primary record is kept (with a new ID returned in the response), the other is removed. This cannot be undone.
    .OUTPUTS
        PSCustomObject. The merged record.
    .EXAMPLE
        Merge-HubSpotObject -ObjectType contacts -PrimaryId 51 -MergeId 101
    .LINK
        https://developers.hubspot.com/docs/api-reference/latest/crm/understanding-the-crm
    #>
    [CmdletBinding(SupportsShouldProcess, ConfirmImpact = 'High')]
    param (
        [Parameter(Mandatory)]
        [string]
        #The object type name (e.g contacts) or ID (e.g 0-1, or 2-123456 for a custom object)
        $ObjectType,
        [Parameter(Mandatory)]
        [string]
        #The ID of the record to keep
        $PrimaryId,
        [Parameter(Mandatory)]
        [string]
        #The ID of the record to merge into the primary record
        $MergeId
    )

    if($PSCmdlet.ShouldProcess("$ObjectType $MergeId", "Merge into $PrimaryId")){
        Invoke-HubSpotRestMethod -Uri "crm/objects/2026-09/$ObjectType/merge" -Method Post -Body @{ primaryObjectId = $PrimaryId; objectIdToMerge = $MergeId }
    }
}
