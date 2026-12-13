function Get-HubSpotFee {
    <#
    .SYNOPSIS
        Retrieves fees from HubSpot
    .DESCRIPTION
        Gets a record by ID (or by a unique property with -IdProperty), or lists all fees.
    .NOTES
        Uses Get-HubSpotObject as a template function, with -ObjectType fees.
    .EXAMPLE
        Get-HubSpotFee -Limit 10 -Properties hs_label
        Returns 10 fees with the hs_label property
    .LINK
        https://developers.hubspot.com/docs/api-reference/latest/crm/objects/fees/guide
    #>
    [CmdletBinding(DefaultParameterSetName = 'List')]
    param ()
    DynamicParam { Import-HubSpotTemplateParameter Get-HubSpotObject }

    process {
        Get-HubSpotObject -ObjectType 'fees' @PSBoundParameters
    }
}