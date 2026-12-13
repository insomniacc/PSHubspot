function New-HubSpotEventDefinitionProperty {
    <#
    .SYNOPSIS
        Adds a property to a custom event definition
    .OUTPUTS
        PSCustomObject. The new property.
    .DESCRIPTION
        Adds a property that the custom event's occurrences can be sent with.
    .EXAMPLE
        New-HubSpotEventDefinitionProperty -EventName signed_up -Label Seats -Name seats -Type number
    .EXAMPLE
        New-HubSpotEventDefinitionProperty -EventName signed_up -Label Source -Type enumeration -Options @{ label = 'Web'; value = 'web'; displayOrder = 0; hidden = $false }
    .LINK
        https://developers.hubspot.com/docs/api-reference/latest/events/define-events/create-event-property
    #>
    [CmdletBinding(SupportsShouldProcess)]
    param (
        [Parameter(Mandatory, Position = 0)]
        [string]
        #The event's name
        $EventName,
        [Parameter(Mandatory)]
        [string]
        #The label shown in HubSpot
        $Label,
        [Parameter(Mandatory)]
        [string]
        #The data type, e.g string, number, enumeration or datetime
        $Type,
        [Parameter()]
        [string]
        #The internal name, by default made from the label
        $Name,
        [Parameter()]
        [string]
        #The description
        $Description,
        [Parameter()]
        [object[]]
        #The options of an enumeration property, each with label, value, displayOrder and hidden
        $Options
    )

    $Body = @{ label = $Label; type = $Type }
    if($Name){ $Body.name = $Name }
    if($Description){ $Body.description = $Description }
    if($Options){ $Body.options = @($Options) }
    if($PSCmdlet.ShouldProcess("event $EventName", "Add property $Label")){
        Invoke-HubSpotRestMethod -Uri "events/2026-09/event-definitions/$EventName/property" -Method Post -Body $Body
    }
}
