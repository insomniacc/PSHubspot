function Set-HubSpotEventDefinition {
    <#
    .SYNOPSIS
        Updates a custom event definition
    .DESCRIPTION
        Changes the label, description or timeline templates of a custom event, or the order and labels of its properties. Only the given settings change.
    .OUTPUTS
        PSCustomObject. The updated definition.
    .EXAMPLE
        Set-HubSpotEventDefinition -Name signed_up -Description 'A trial sign up'
    .EXAMPLE
        Set-HubSpotEventDefinition -Name signed_up -PropertyOrder @{ name = 'plan'; displayOrder = 0 }, @{ name = 'seats'; displayOrder = 1 }
    .LINK
        https://developers.hubspot.com/docs/api-reference/latest/events/define-events/update-event-definition
    #>
    [CmdletBinding(SupportsShouldProcess)]
    param (
        [Parameter(Mandatory, Position = 0, ValueFromPipelineByPropertyName)]
        [string]
        #The event's name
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
        [string]
        #The template of the event's timeline header
        $HeaderTemplate,
        [Parameter()]
        [string]
        #The template of the event's timeline details
        $DetailTemplate,
        [Parameter()]
        [object[]]
        #Property changes, each with the property name, e.g @{ name = 'plan'; displayOrder = 0; label = 'Plan' }
        $PropertyOrder = @()
    )

    process {
        $Body = @{ propertyOrder = @($PropertyOrder) }
        $Fields = @{ Label = 'label'; Description = 'description'; HeaderTemplate = 'headerTemplate'; DetailTemplate = 'detailTemplate' }
        foreach($Key in $Fields.Keys){ if($PSBoundParameters.ContainsKey($Key)){ $Body[$Fields[$Key]] = $PSBoundParameters[$Key] } }
        if($PSCmdlet.ShouldProcess("event $Name", 'Update definition')){
            Invoke-HubSpotRestMethod -Uri "events/2026-09/event-definitions/$Name" -Method Patch -Body $Body
        }
    }
}
