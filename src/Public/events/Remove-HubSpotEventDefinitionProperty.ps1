function Remove-HubSpotEventDefinitionProperty {
    <#
    .SYNOPSIS
        Deletes a property of a custom event definition
    .DESCRIPTION
        Deletes a custom event's property.
    .EXAMPLE
        Remove-HubSpotEventDefinitionProperty -EventName signed_up -Name seats
    .LINK
        https://developers.hubspot.com/docs/api-reference/latest/events/define-events/delete-event-property
    #>
    [CmdletBinding(SupportsShouldProcess, ConfirmImpact = 'High')]
    param (
        [Parameter(Mandatory, Position = 0)]
        [string]
        #The event's name
        $EventName,
        [Parameter(Mandatory, Position = 1, ValueFromPipelineByPropertyName)]
        [string]
        #The property's name
        $Name
    )

    process {
        if($PSCmdlet.ShouldProcess("event $EventName property $Name", 'Delete')){
            Invoke-HubSpotRestMethod -Uri "events/2026-09/event-definitions/$EventName/property/$Name" -Method Delete
        }
    }
}
