function New-HubSpotCrmUser {
    <#
    .SYNOPSIS
        Creates a record in HubSpot CRM user records
    .DESCRIPTION
        Creates a record with the given properties, optionally associated with other records.
    .NOTES
        Uses New-HubSpotObject as a template function, with -ObjectType users.
    .EXAMPLE
        New-HubSpotCrmUser -Properties @{ hs_internal_user_id = 'Example' }
    .LINK
        https://developers.hubspot.com/docs/api-reference/latest/crm/objects/users/guide
    #>
    [Diagnostics.CodeAnalysis.SuppressMessageAttribute('PSShouldProcess', '')]
    [CmdletBinding(SupportsShouldProcess)]
    param ()
    DynamicParam { Import-HubSpotTemplateParameter New-HubSpotObject }

    process {
        New-HubSpotObject -ObjectType 'users' @PSBoundParameters
    }
}