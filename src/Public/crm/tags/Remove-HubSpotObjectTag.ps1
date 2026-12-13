function Remove-HubSpotObjectTag {
    <#
    .SYNOPSIS
        Deletes a record tag
    .DESCRIPTION
        Deletes a tag of an object type.
    .EXAMPLE
        Remove-HubSpotObjectTag -ObjectTypeId 0-3 -TagId 12
    .LINK
        https://developers.hubspot.com/docs/api-reference/latest/crm/objects/object-tags/guide
    #>
    [CmdletBinding(SupportsShouldProcess, ConfirmImpact = 'High')]
    param (
        [Parameter(Mandatory)]
        [string]
        #The object type ID, e.g 0-3 for deals
        $ObjectTypeId,
        [Parameter(Mandatory, ValueFromPipelineByPropertyName)]
        [Alias('id')]
        [string]
        #The tag's ID
        $TagId
    )

    process {
        if($PSCmdlet.ShouldProcess("tag $TagId", 'Delete')){
            Invoke-HubSpotRestMethod -Uri "crm/object-tags/2026-09/$ObjectTypeId/$TagId" -Method Delete
        }
    }
}
