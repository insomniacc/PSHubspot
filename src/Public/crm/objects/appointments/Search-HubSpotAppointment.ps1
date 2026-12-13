function Search-HubSpotAppointment {
    <#
    .SYNOPSIS
        Searches appointments in HubSpot
    .DESCRIPTION
        Searches appointments with filters, a text query and sorting.
    .NOTES
        Uses Search-HubSpotObject as a template function, with -ObjectType appointments.
    .EXAMPLE
        Search-HubSpotAppointment -Filter @{ propertyName = 'hs_appointment_name'; operator = 'HAS_PROPERTY' } -Limit 10
        Returns 10 appointments that have a value for hs_appointment_name
    .LINK
        https://developers.hubspot.com/docs/api-reference/latest/crm/objects/appointments/guide
    #>
    [CmdletBinding()]
    param ()
    DynamicParam { Import-HubSpotTemplateParameter Search-HubSpotObject }

    process {
        Search-HubSpotObject -ObjectType 'appointments' @PSBoundParameters
    }
}