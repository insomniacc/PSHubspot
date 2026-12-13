function Set-HubSpotEventDefinitionProperty {
    <#
    .SYNOPSIS
        Updates a property of a custom event definition
    .DESCRIPTION
        Changes the label, description, position, visibility or options of a custom event's property. Only the given settings change.
    .OUTPUTS
        PSCustomObject. The updated property.
    .EXAMPLE
        Set-HubSpotEventDefinitionProperty -EventName signed_up -Name seats -Label 'Seat count'
    .LINK
        https://developers.hubspot.com/docs/api-reference/latest/events/define-events/update-event-property
    #>
    [CmdletBinding(SupportsShouldProcess)]
    param (
        [Parameter(Mandatory, Position = 0)]
        [string]
        #The event's name
        $EventName,
        [Parameter(Mandatory, Position = 1, ValueFromPipelineByPropertyName)]
        [string]
        #The property's name
        $Name,
        [Parameter()]
        [string]
        #The label shown in HubSpot
        $Label,
        [Parameter()]
        [string]
        #The description
        $Description,
        [Parameter()]
        [int]
        #The property's position
        $DisplayOrder,
        [Parameter()]
        [bool]
        #Hides the property in HubSpot
        $Hidden,
        [Parameter()]
        [object[]]
        #Replaces the options of an enumeration property
        $Options
    )

    process {
        $Body = @{}
        $Fields = @{ Label = 'label'; Description = 'description'; DisplayOrder = 'displayOrder'; Hidden = 'hidden' }
        foreach($Key in $Fields.Keys){ if($PSBoundParameters.ContainsKey($Key)){ $Body[$Fields[$Key]] = $PSBoundParameters[$Key] } }
        if($Options){ $Body.options = @($Options) }
        if($PSCmdlet.ShouldProcess("event $EventName property $Name", 'Update')){
            Invoke-HubSpotRestMethod -Uri "events/2026-09/event-definitions/$EventName/property/$Name" -Method Patch -Body $Body
        }
    }
}
