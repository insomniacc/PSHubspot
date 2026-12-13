function Get-HubSpotContract {
    <#
    .SYNOPSIS
        Retrieves contracts from HubSpot
    .DESCRIPTION
        Gets a record by ID (or by a unique property with -IdProperty), or lists all contracts.
    .NOTES
        Uses Get-HubSpotObject as a template function, with -ObjectType contracts.
    .EXAMPLE
        Get-HubSpotContract -Limit 10 -Properties hs_name
        Returns 10 contracts with the hs_name property
    .LINK
        https://developers.hubspot.com/docs/api-reference/latest/crm/objects/contracts/guide
    #>
    [CmdletBinding(DefaultParameterSetName = 'List')]
    param ()
    DynamicParam { Import-HubSpotTemplateParameter Get-HubSpotObject }

    process {
        Get-HubSpotObject -ObjectType 'contracts' @PSBoundParameters
    }
}