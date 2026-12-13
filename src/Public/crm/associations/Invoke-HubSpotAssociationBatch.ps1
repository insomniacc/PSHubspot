function Invoke-HubSpotAssociationBatch {
    <#
    .SYNOPSIS
        Creates, reads or removes many associations between two object types in batches
    .DESCRIPTION
        Sends the inputs in batches of 1000 (the most HubSpot accepts per call).
        Inputs per action:
          Read:          a record ID, or a record from another command (e.g Get-HubSpotContact)
          CreateDefault: @{ from = @{ id = '51' }; to = @{ id = '1001' } }
          Create:        @{ from = @{ id = '51' }; to = @{ id = '1001' }; types = @(@{ associationCategory = 'HUBSPOT_DEFINED'; associationTypeId = 1 }) }
          ArchiveLabels: as Create, removes only the given labels
          Archive:       @{ from = @{ id = '51' }; to = @(@{ id = '1001' }, @{ id = '1002' }) }, removes all associations with those records
        Errors for individual inputs are written as non-terminating errors. A record without associations is not an error for Read.
    .OUTPUTS
        PSCustomObject. For Read, each record's 'from' ID and its associations in 'to'. For Create and CreateDefault, the associations created.
    .EXAMPLE
        Get-HubSpotContact -Limit 50 | Invoke-HubSpotAssociationBatch -ObjectType contacts -ToObjectType companies -Action Read
    .EXAMPLE
        Invoke-HubSpotAssociationBatch -ObjectType contacts -ToObjectType companies -Action CreateDefault -Inputs @{ from = @{ id = '51' }; to = @{ id = '1001' } }
    .LINK
        https://developers.hubspot.com/docs/api-reference/latest/crm/associations/associate-records/guide
    #>
    [CmdletBinding(SupportsShouldProcess)]
    param (
        [Parameter(Mandatory)]
        [string]
        #The object type the associations are from, e.g contacts
        $ObjectType,
        [Parameter(Mandatory)]
        [string]
        #The object type the associations are to, e.g companies
        $ToObjectType,
        [Parameter(Mandatory)]
        [ValidateSet('Read', 'Create', 'CreateDefault', 'Archive', 'ArchiveLabels')]
        [string]
        #The batch action
        $Action,
        [Parameter(Mandatory, ValueFromPipeline)]
        [object[]]
        #The inputs, see the description for the shape each action expects
        $Inputs
    )

    begin {
        $All = [System.Collections.Generic.List[object]]::new()
        $Path = @{ Read = 'read'; Create = 'create'; CreateDefault = 'associate/default'; Archive = 'archive'; ArchiveLabels = 'labels/archive' }[$Action]
    }
    process {
        foreach($InputObject in $Inputs){
            if($Action -eq 'Read'){
                $InputObject = @{ id = if($InputObject -is [string] -or $InputObject -is [ValueType]){ "$InputObject" }else{ "$($InputObject.id)" } }
            }
            $All.Add($InputObject)
        }
    }
    end {
        if($Action -ne 'Read' -and -not $PSCmdlet.ShouldProcess("$($All.Count) $ObjectType to $ToObjectType associations", $Action)){ return }

        for($Index = 0; $Index -lt $All.Count; $Index += 1000){
            $Body = @{ inputs = $All.GetRange($Index, [Math]::Min(1000, $All.Count - $Index)).ToArray() }
            (Invoke-HubSpotRestMethod -Uri "crm/associations/2026-09/$ObjectType/$ToObjectType/batch/$Path" -Method Post -Body $Body).results
        }
    }
}
