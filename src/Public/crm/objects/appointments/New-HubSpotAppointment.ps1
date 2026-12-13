function New-HubSpotAppointment {
    <#
    .SYNOPSIS
        Creates a record in HubSpot appointments
    .DESCRIPTION
        Creates a record with the given properties, optionally associated with other records.
    .NOTES
        Uses New-HubSpotObject as a template function, with -ObjectType appointments.
    .EXAMPLE
        New-HubSpotAppointment -Properties @{ hs_appointment_name = 'Example' }
    .LINK
        https://developers.hubspot.com/docs/api-reference/latest/crm/objects/appointments/guide
    #>
    [Diagnostics.CodeAnalysis.SuppressMessageAttribute('PSShouldProcess', '')]
    [CmdletBinding(SupportsShouldProcess)]
    param ()
    DynamicParam { Import-HubSpotTemplateParameter New-HubSpotObject }

    process {
        New-HubSpotObject -ObjectType 'appointments' @PSBoundParameters
    }
}