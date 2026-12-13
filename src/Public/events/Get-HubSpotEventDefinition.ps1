function Get-HubSpotEventDefinition {
    <#
    .SYNOPSIS
        Retrieves custom event definitions
    .DESCRIPTION
        Returns the account's custom event definitions, optionally searched by name, or one by name.
    .OUTPUTS
        PSCustomObject. name, fullyQualifiedName (the event name to send events with), labels, description, primaryObjectId, properties...
    .EXAMPLE
        Get-HubSpotEventDefinition
    .EXAMPLE
        Get-HubSpotEventDefinition -Name signed_up
    .LINK
        https://developers.hubspot.com/docs/api-reference/latest/events/define-events/guide
    #>
    [CmdletBinding(DefaultParameterSetName = 'List')]
    param (
        [Parameter(Mandatory, Position = 0, ParameterSetName = 'Name', ValueFromPipelineByPropertyName)]
        [string]
        #The event's name
        $Name,
        [Parameter(ParameterSetName = 'List')]
        [string]
        #Returns the events whose name contains this text
        $Search,
        [Parameter(ParameterSetName = 'List')]
        [switch]
        #Includes the events' properties
        $IncludeProperties
    )

    process {
        if($Name){
            Invoke-HubSpotRestMethod -Uri "events/2026-09/event-definitions/$Name"
        }else{
            Invoke-HubSpotRestMethod -Uri 'events/2026-09/event-definitions' -Query @{ searchString = $Search; includeProperties = $IncludeProperties.IsPresent; limit = 100 } -Paginate
        }
    }
}
