function Set-HubSpotObject {
    <#
    .SYNOPSIS
        Updates a CRM record of any object type
    .DESCRIPTION
        Updates the given properties of a record, found by ID or by a unique property with -IdProperty. Properties not given are left as they are, an empty string clears a value.
        Object specific commands (e.g Set-HubSpotContact) use this as a template function.
    .OUTPUTS
        PSCustomObject. The updated record.
    .EXAMPLE
        Set-HubSpotObject -ObjectType contacts -Id 51 -Properties @{ jobtitle = 'Engineer' }
    .EXAMPLE
        Get-HubSpotContact -Id 'maria@example.com' -IdProperty email | Set-HubSpotContact -Properties @{ lifecyclestage = 'customer' }
    .LINK
        https://developers.hubspot.com/docs/api-reference/latest/crm/understanding-the-crm
    #>
    [CmdletBinding(SupportsShouldProcess)]
    param (
        [Parameter(Mandatory)]
        [string]
        #The object type name (e.g contacts) or ID (e.g 0-1, or 2-123456 for a custom object)
        $ObjectType,
        [Parameter(Mandatory, ValueFromPipelineByPropertyName)]
        [string]
        #The record ID, or the value of the -IdProperty property
        $Id,
        [Parameter(Mandatory)]
        [System.Collections.IDictionary]
        #The property values to set, e.g @{ jobtitle = 'Engineer' }
        $Properties,
        [Parameter()]
        [string]
        #A unique property to find the record by instead of its ID, e.g email
        $IdProperty
    )

    process {
        if($PSCmdlet.ShouldProcess("$ObjectType $Id", 'Update')){
            Invoke-HubSpotRestMethod -Uri "crm/objects/2026-09/$ObjectType/$([uri]::EscapeDataString($Id))" -Method Patch -Query @{ idProperty = $IdProperty } -Body @{ properties = $Properties }
        }
    }
}
