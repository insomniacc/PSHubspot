function Invoke-HubSpotObjectBatch {
    <#
    .SYNOPSIS
        Creates, reads, updates, upserts or archives many CRM records in batches
    .DESCRIPTION
        Sends the inputs in batches of 100 (the most HubSpot accepts per call).
        Inputs per action (IDs can be given as plain strings for Read and Archive):
          Create:  @{ properties = @{...}; associations = @(...) }
          Read:    'id' or @{ id = '...' } (with -IdProperty, the unique property value)
          Update:  @{ id = '...'; properties = @{...} } (optionally idProperty)
          Upsert:  @{ id = '...'; idProperty = 'email'; properties = @{...} }
          Archive: 'id' or @{ id = '...' }
        Errors for individual records in a batch are written as non-terminating errors.
    .OUTPUTS
        PSCustomObject. The created, read, updated or upserted records (Archive returns nothing).
    .EXAMPLE
        Invoke-HubSpotObjectBatch -ObjectType contacts -Action Create -Inputs @{ properties = @{ email = 'a@example.com' } }, @{ properties = @{ email = 'b@example.com' } }
    .EXAMPLE
        '51','101' | Invoke-HubSpotObjectBatch -ObjectType contacts -Action Read -Properties email
    .EXAMPLE
        Invoke-HubSpotObjectBatch -ObjectType contacts -Action Upsert -Inputs @{ id = 'a@example.com'; idProperty = 'email'; properties = @{ firstname = 'Ann' } }
    .LINK
        https://developers.hubspot.com/docs/api-reference/latest/crm/understanding-the-crm
    #>
    [CmdletBinding(SupportsShouldProcess)]
    param (
        [Parameter(Mandatory)]
        [string]
        #The object type name (e.g contacts) or ID (e.g 0-1, or 2-123456 for a custom object)
        $ObjectType,
        [Parameter(Mandatory)]
        [ValidateSet('Create', 'Read', 'Update', 'Upsert', 'Archive')]
        [string]
        #The batch action
        $Action,
        [Parameter(Mandatory, ValueFromPipeline)]
        [object[]]
        #The records, see the description for the shape each action expects
        $Inputs,
        [Parameter()]
        [string[]]
        #Read only: properties to return
        $Properties,
        [Parameter()]
        [string[]]
        #Read only: properties to return with their history of values
        $PropertiesWithHistory,
        [Parameter()]
        [string]
        #Read only: a unique property the inputs refer to instead of record IDs, e.g email
        $IdProperty
    )

    begin {
        $All = [System.Collections.Generic.List[object]]::new()
    }
    process {
        foreach($InputObject in $Inputs){
            #? Read and Archive only need the ID, so plain IDs and records returned by other commands (e.g Get-HubSpotContact) are accepted
            if($Action -in 'Read', 'Archive'){
                $InputObject = @{ id = if($InputObject -is [string] -or $InputObject -is [ValueType]){ "$InputObject" }else{ "$($InputObject.id)" } }
            }
            $All.Add($InputObject)
        }
    }
    end {
        if(-not $PSCmdlet.ShouldProcess("$($All.Count) $ObjectType records", $Action)){ return }

        for($Index = 0; $Index -lt $All.Count; $Index += 100){
            $Body = [ordered]@{ inputs = $All.GetRange($Index, [Math]::Min(100, $All.Count - $Index)).ToArray() }
            if($Action -eq 'Read'){
                $Body.properties = @($Properties | Where-Object { $_ })
                $Body.propertiesWithHistory = @($PropertiesWithHistory | Where-Object { $_ })
                if($IdProperty){ $Body.idProperty = $IdProperty }
            }
            (Invoke-HubSpotRestMethod -Uri "crm/objects/2026-09/$ObjectType/batch/$($Action.ToLower())" -Method Post -Body $Body).results
        }
    }
}
