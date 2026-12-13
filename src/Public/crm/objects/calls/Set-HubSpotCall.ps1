function Set-HubSpotCall {
    <#
    .SYNOPSIS
        Updates a record in HubSpot calls
    .DESCRIPTION
        Updates the given properties of a record, found by ID or by a unique property with -IdProperty.
    .NOTES
        Uses Set-HubSpotObject as a template function, with -ObjectType calls.
    .EXAMPLE
        Set-HubSpotCall -Id 123 -Properties @{ hs_call_title = 'Example' }
    .LINK
        https://developers.hubspot.com/docs/api-reference/latest/crm/activities/calls/guide
    #>
    [Diagnostics.CodeAnalysis.SuppressMessageAttribute('PSShouldProcess', '')]
    [CmdletBinding(SupportsShouldProcess)]
    param ()
    DynamicParam { Import-HubSpotTemplateParameter Set-HubSpotObject }

    process {
        Set-HubSpotObject -ObjectType 'calls' @PSBoundParameters
    }
}