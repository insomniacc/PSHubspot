function Remove-HubSpotEventDefinition {
    <#
    .SYNOPSIS
        Deletes a custom event definition
    .DESCRIPTION
        Deletes a custom event definition.
    .EXAMPLE
        Remove-HubSpotEventDefinition -Name signed_up
    .LINK
        https://developers.hubspot.com/docs/api-reference/latest/events/define-events/delete-event-definition
    #>
    [CmdletBinding(SupportsShouldProcess, ConfirmImpact = 'High')]
    param (
        [Parameter(Mandatory, Position = 0, ValueFromPipelineByPropertyName)]
        [string]
        #The event's name
        $Name
    )

    process {
        if($PSCmdlet.ShouldProcess("event $Name", 'Delete definition')){
            Invoke-HubSpotRestMethod -Uri "events/2026-09/event-definitions/$Name" -Method Delete
        }
    }
}
