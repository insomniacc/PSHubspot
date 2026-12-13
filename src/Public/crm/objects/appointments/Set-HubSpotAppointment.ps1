function Set-HubSpotAppointment {
    <#
    .SYNOPSIS
        Updates a record in HubSpot appointments
    .DESCRIPTION
        Updates the given properties of a record, found by ID or by a unique property with -IdProperty.
    .NOTES
        Uses Set-HubSpotObject as a template function, with -ObjectType appointments.
    .EXAMPLE
        Set-HubSpotAppointment -Id 123 -Properties @{ hs_appointment_name = 'Example' }
    .LINK
        https://developers.hubspot.com/docs/api-reference/latest/crm/objects/appointments/guide
    #>
    [Diagnostics.CodeAnalysis.SuppressMessageAttribute('PSShouldProcess', '')]
    [CmdletBinding(SupportsShouldProcess)]
    param ()
    DynamicParam { Import-HubSpotTemplateParameter Set-HubSpotObject }

    process {
        Set-HubSpotObject -ObjectType 'appointments' @PSBoundParameters
    }
}