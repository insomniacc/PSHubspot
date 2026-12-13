function Get-HubSpotObjectLibrary {
    <#
    .SYNOPSIS
        Retrieves which optional CRM objects are turned on
    .DESCRIPTION
        Returns whether objects from the object library (e.g appointments, courses, listings, services) are turned on in the account.
    .OUTPUTS
        PSCustomObject. enablementByObjectTypeId (object type ID: true or false), or enablement for one object type.
    .EXAMPLE
        Get-HubSpotObjectLibrary
    .EXAMPLE
        (Get-HubSpotObjectLibrary -ObjectTypeId 0-421).enablement
    .LINK
        https://developers.hubspot.com/docs/api-reference/latest/crm/crm-data-model/get-object-library
    #>
    [CmdletBinding()]
    param (
        [Parameter(ValueFromPipelineByPropertyName)]
        [string]
        #The object type ID, by default every optional object is returned
        $ObjectTypeId
    )

    process {
        Invoke-HubSpotRestMethod -Uri ('crm/object-library/2026-09/enablement' + $(if($ObjectTypeId){ "/$ObjectTypeId" }))
    }
}
