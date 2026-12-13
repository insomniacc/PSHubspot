function Get-HubSpotContact {
    <#
    .SYNOPSIS
        Retrieves contacts from HubSpot
    .DESCRIPTION
        Gets a record by ID (or by a unique property with -IdProperty), or lists all contacts.
    .NOTES
        Uses Get-HubSpotObject as a template function, with -ObjectType contacts.
    .EXAMPLE
        Get-HubSpotContact -Limit 10 -Properties email
        Returns 10 contacts with the email property
    .LINK
        https://developers.hubspot.com/docs/api-reference/latest/crm/objects/contacts/guide
    #>
    [CmdletBinding(DefaultParameterSetName = 'List')]
    param ()
    DynamicParam { Import-HubSpotTemplateParameter Get-HubSpotObject }

    process {
        Get-HubSpotObject -ObjectType 'contacts' @PSBoundParameters
    }
}