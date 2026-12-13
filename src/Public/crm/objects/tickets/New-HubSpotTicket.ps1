function New-HubSpotTicket {
    <#
    .SYNOPSIS
        Creates a record in HubSpot tickets
    .DESCRIPTION
        Creates a record with the given properties, optionally associated with other records.
    .NOTES
        Uses New-HubSpotObject as a template function, with -ObjectType tickets.
    .EXAMPLE
        New-HubSpotTicket -Properties @{ subject = 'Example' }
    .LINK
        https://developers.hubspot.com/docs/api-reference/latest/crm/objects/tickets/guide
    #>
    [Diagnostics.CodeAnalysis.SuppressMessageAttribute('PSShouldProcess', '')]
    [CmdletBinding(SupportsShouldProcess)]
    param ()
    DynamicParam { Import-HubSpotTemplateParameter New-HubSpotObject }

    process {
        New-HubSpotObject -ObjectType 'tickets' @PSBoundParameters
    }
}