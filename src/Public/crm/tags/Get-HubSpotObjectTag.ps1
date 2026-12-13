function Get-HubSpotObjectTag {
    <#
    .SYNOPSIS
        Retrieves record tags
    .DESCRIPTION
        Returns the tags of an object type (e.g deal tags), or one tag. Tags label records that match their filters.
    .OUTPUTS
        PSCustomObject. Tags with id, name, color, description, filterBranch and filterPipelineIds.
    .EXAMPLE
        Get-HubSpotObjectTag -ObjectTypeId 0-3
    .LINK
        https://developers.hubspot.com/docs/api-reference/latest/crm/objects/object-tags/guide
    #>
    [CmdletBinding()]
    param (
        [Parameter(Mandatory)]
        [string]
        #The object type ID, e.g 0-3 for deals
        $ObjectTypeId,
        [Parameter(ValueFromPipelineByPropertyName)]
        [Alias('id')]
        [string]
        #The tag's ID, by default all tags are returned
        $TagId
    )

    process {
        if($TagId){
            Invoke-HubSpotRestMethod -Uri "crm/object-tags/2026-09/$ObjectTypeId/$TagId"
        }else{
            (Invoke-HubSpotRestMethod -Uri "crm/object-tags/2026-09/$ObjectTypeId").results
        }
    }
}
