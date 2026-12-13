function Set-HubSpotTicket {
    <#
    .SYNOPSIS
        Updates a record in HubSpot tickets
    .DESCRIPTION
        Updates the given properties of a record, found by ID or by a unique property with -IdProperty.
    .NOTES
        Uses Set-HubSpotObject as a template function, with -ObjectType tickets.
    .EXAMPLE
        Set-HubSpotTicket -Id 123 -Properties @{ subject = 'Example' }
    .LINK
        https://developers.hubspot.com/docs/api-reference/latest/crm/objects/tickets/guide
    #>
    [Diagnostics.CodeAnalysis.SuppressMessageAttribute('PSShouldProcess', '')]
    [CmdletBinding(SupportsShouldProcess)]
    param ()
    DynamicParam { Import-HubSpotTemplateParameter Set-HubSpotObject }

    process {
        Set-HubSpotObject -ObjectType 'tickets' @PSBoundParameters
    }
}