function Get-HubSpotAppointment {
    <#
    .SYNOPSIS
        Retrieves appointments from HubSpot
    .DESCRIPTION
        Gets a record by ID (or by a unique property with -IdProperty), or lists all appointments.
    .NOTES
        Uses Get-HubSpotObject as a template function, with -ObjectType appointments.
    .EXAMPLE
        Get-HubSpotAppointment -Limit 10 -Properties hs_appointment_name
        Returns 10 appointments with the hs_appointment_name property
    .LINK
        https://developers.hubspot.com/docs/api-reference/latest/crm/objects/appointments/guide
    #>
    [CmdletBinding(DefaultParameterSetName = 'List')]
    param ()
    DynamicParam { Import-HubSpotTemplateParameter Get-HubSpotObject }

    process {
        Get-HubSpotObject -ObjectType 'appointments' @PSBoundParameters
    }
}