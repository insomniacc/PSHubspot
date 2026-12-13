function Get-HubSpotTax {
    <#
    .SYNOPSIS
        Retrieves taxes from HubSpot
    .DESCRIPTION
        Gets a record by ID (or by a unique property with -IdProperty), or lists all taxes.
    .NOTES
        Uses Get-HubSpotObject as a template function, with -ObjectType taxes.
    .EXAMPLE
        Get-HubSpotTax -Limit 10 -Properties hs_label
        Returns 10 taxes with the hs_label property
    .LINK
        https://developers.hubspot.com/docs/api-reference/latest/crm/objects/taxes/guide
    #>
    [CmdletBinding(DefaultParameterSetName = 'List')]
    param ()
    DynamicParam { Import-HubSpotTemplateParameter Get-HubSpotObject }

    process {
        Get-HubSpotObject -ObjectType 'taxes' @PSBoundParameters
    }
}