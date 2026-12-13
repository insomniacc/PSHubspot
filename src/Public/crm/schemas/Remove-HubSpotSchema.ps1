function Remove-HubSpotSchema {
    <#
    .SYNOPSIS
        Deletes a custom object
    .DESCRIPTION
        Archives a custom object that has no records left. -Purge permanently deletes an archived custom object, so its name can be used again.
    .EXAMPLE
        Remove-HubSpotSchema -ObjectType 2-123456
    .EXAMPLE
        Remove-HubSpotSchema -ObjectType 2-123456 -Purge
        Permanently deletes the archived custom object
    .LINK
        https://developers.hubspot.com/docs/api-reference/latest/crm/objects/schemas/guide
    #>
    [CmdletBinding(SupportsShouldProcess, ConfirmImpact = 'High')]
    param (
        [Parameter(Mandatory, ValueFromPipelineByPropertyName)]
        [Alias('objectTypeId')]
        [string]
        #The object type ID (e.g 2-123456) or fully qualified name
        $ObjectType,
        [Parameter()]
        [switch]
        #Permanently deletes an already archived custom object
        $Purge
    )

    process {
        if($PSCmdlet.ShouldProcess($ObjectType, $(if($Purge){ 'Permanently delete custom object' }else{ 'Archive custom object' }))){
            $Query = @{}
            if($Purge){ $Query.archived = $true }
            Invoke-HubSpotRestMethod -Uri "crm-object-schemas/2026-09/schemas/$ObjectType" -Method Delete -Query $Query
        }
    }
}
