function Set-HubSpotCrmUser {
    <#
    .SYNOPSIS
        Updates a record in HubSpot CRM user records
    .DESCRIPTION
        Updates the given properties of a record, found by ID or by a unique property with -IdProperty.
    .NOTES
        Uses Set-HubSpotObject as a template function, with -ObjectType users.
    .EXAMPLE
        Set-HubSpotCrmUser -Id 123 -Properties @{ hs_internal_user_id = 'Example' }
    .LINK
        https://developers.hubspot.com/docs/api-reference/latest/crm/objects/users/guide
    #>
    [Diagnostics.CodeAnalysis.SuppressMessageAttribute('PSShouldProcess', '')]
    [CmdletBinding(SupportsShouldProcess)]
    param ()
    DynamicParam { Import-HubSpotTemplateParameter Set-HubSpotObject }

    process {
        Set-HubSpotObject -ObjectType 'users' @PSBoundParameters
    }
}