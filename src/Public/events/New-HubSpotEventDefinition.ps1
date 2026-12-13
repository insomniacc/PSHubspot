function New-HubSpotEventDefinition {
    <#
    .SYNOPSIS
        Creates a custom event definition
    .DESCRIPTION
        Creates a custom event that can then be sent with Send-HubSpotEvent, using the fullyQualifiedName of the new definition.
    .OUTPUTS
        PSCustomObject. The new definition, including its fullyQualifiedName.
    .EXAMPLE
        New-HubSpotEventDefinition -Label 'Signed up' -Name signed_up -PrimaryObject CONTACT -Properties @{ label = 'Plan'; name = 'plan'; type = 'string' }
    .EXAMPLE
        New-HubSpotEventDefinition -Label 'Order shipped' -PrimaryObject DEAL -CustomMatching @{ eventPropertyName = 'order_ref'; targetObjectPropertyName = 'order_reference' } -Properties @{ label = 'Order'; name = 'order_ref'; type = 'string' }
        Associates the events with the deal whose order_reference, a unique property, matches the event's order_ref
    .LINK
        https://developers.hubspot.com/docs/api-reference/latest/events/define-events/guide
    #>
    [CmdletBinding(SupportsShouldProcess)]
    param (
        [Parameter(Mandatory, Position = 0)]
        [string]
        #The label shown in HubSpot
        $Label,
        [Parameter()]
        [string]
        #The internal name, by default made from the label
        $Name,
        [Parameter()]
        [string]
        #The object the events are associated with, e.g CONTACT, COMPANY, DEAL, TICKET or a custom object's ID
        $PrimaryObject,
        [Parameter()]
        [string]
        #The description
        $Description,
        [Parameter()]
        [object[]]
        #The event's properties, each with a label and type (string, number, enumeration, datetime), e.g @{ label = 'Plan'; name = 'plan'; type = 'string' }
        $Properties = @(),
        [Parameter()]
        [switch]
        #Leaves out HubSpot's default event properties
        $NoDefaultProperties,
        [Parameter()]
        [hashtable]
        #Matches the events to records by the value of a unique property instead of by ID, e.g @{ eventPropertyName = 'order_ref'; targetObjectPropertyName = 'order_reference' }
        $CustomMatching
    )

    $Body = @{ label = $Label; includeDefaultProperties = -not $NoDefaultProperties; propertyDefinitions = @($Properties) }
    if($Name){ $Body.name = $Name }
    if($PrimaryObject){ $Body.primaryObject = $PrimaryObject }
    if($Description){ $Body.description = $Description }
    if($CustomMatching){ $Body.customMatchingId = @{ primaryObjectRule = $CustomMatching } }
    if($PSCmdlet.ShouldProcess($Label, 'Create event definition')){
        Invoke-HubSpotRestMethod -Uri 'events/2026-09/event-definitions' -Method Post -Body $Body
    }
}
