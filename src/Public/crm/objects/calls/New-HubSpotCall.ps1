function New-HubSpotCall {
    <#
    .SYNOPSIS
        Creates a record in HubSpot calls
    .DESCRIPTION
        Creates a record with the given properties, optionally associated with other records.
    .NOTES
        Uses New-HubSpotObject as a template function, with -ObjectType calls.
    .EXAMPLE
        New-HubSpotCall -Properties @{ hs_call_title = 'Example' }
    .LINK
        https://developers.hubspot.com/docs/api-reference/latest/crm/activities/calls/guide
    #>
    [Diagnostics.CodeAnalysis.SuppressMessageAttribute('PSShouldProcess', '')]
    [CmdletBinding(SupportsShouldProcess)]
    param ()
    DynamicParam { Import-HubSpotTemplateParameter New-HubSpotObject }

    process {
        New-HubSpotObject -ObjectType 'calls' @PSBoundParameters
    }
}