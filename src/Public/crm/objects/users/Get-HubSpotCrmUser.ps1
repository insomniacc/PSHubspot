function Get-HubSpotCrmUser {
    <#
    .SYNOPSIS
        Retrieves CRM user records from HubSpot
    .DESCRIPTION
        Gets a record by ID (or by a unique property with -IdProperty), or lists all CRM user records.
    .NOTES
        Uses Get-HubSpotObject as a template function, with -ObjectType users.
    .EXAMPLE
        Get-HubSpotCrmUser -Limit 10 -Properties hs_internal_user_id
        Returns 10 CRM user records with the hs_internal_user_id property
    .LINK
        https://developers.hubspot.com/docs/api-reference/latest/crm/objects/users/guide
    #>
    [CmdletBinding(DefaultParameterSetName = 'List')]
    param ()
    DynamicParam { Import-HubSpotTemplateParameter Get-HubSpotObject }

    process {
        Get-HubSpotObject -ObjectType 'users' @PSBoundParameters
    }
}