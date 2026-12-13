function New-HubSpotWebhookSubscription {
    <#
    .SYNOPSIS
        Subscribes an app to a webhook event
    .DESCRIPTION
        Subscribes an app to an event type, e.g contacts being created or a property changing. propertyChange events need -PropertyName; object.* events need -ObjectTypeId.
        Active subscriptions need the app's webhook URL, see Set-HubSpotWebhookSetting.
        Uses the developer API key (see Set-HubSpotAuth -DeveloperApiKey).
    .OUTPUTS
        PSCustomObject. The new subscription, including its id.
    .EXAMPLE
        New-HubSpotWebhookSubscription -AppId 123456 -EventType contact.creation
    .EXAMPLE
        New-HubSpotWebhookSubscription -AppId 123456 -EventType contact.propertyChange -PropertyName email -Active $false
        Creates a paused subscription
    .LINK
        https://developers.hubspot.com/docs/api-reference/latest/webhooks/guide
    #>
    [CmdletBinding(SupportsShouldProcess)]
    param (
        [Parameter(Mandatory)]
        [string]
        #The app's ID
        $AppId,
        [Parameter(Mandatory, Position = 0)]
        [ValidateSet('company.associationChange', 'company.creation', 'company.deletion', 'company.merge', 'company.propertyChange', 'company.restore', 'contact.associationChange', 'contact.creation', 'contact.deletion', 'contact.merge', 'contact.privacyDeletion', 'contact.propertyChange', 'contact.restore', 'conversation.creation', 'conversation.deletion', 'conversation.newMessage', 'conversation.privacyDeletion', 'conversation.propertyChange', 'deal.associationChange', 'deal.creation', 'deal.deletion', 'deal.merge', 'deal.propertyChange', 'deal.restore', 'event.completed', 'line_item.associationChange', 'line_item.creation', 'line_item.deletion', 'line_item.merge', 'line_item.propertyChange', 'line_item.restore', 'object.associationChange', 'object.creation', 'object.deletion', 'object.merge', 'object.propertyChange', 'object.restore', 'product.creation', 'product.deletion', 'product.merge', 'product.propertyChange', 'product.restore', 'ticket.associationChange', 'ticket.creation', 'ticket.deletion', 'ticket.merge', 'ticket.propertyChange', 'ticket.restore')]
        [string]
        #The event type
        $EventType,
        [Parameter()]
        [string]
        #The property whose changes are sent, for propertyChange events
        $PropertyName,
        [Parameter()]
        [string]
        #The object type ID, for object.* events, e.g 2-123456
        $ObjectTypeId,
        [Parameter()]
        [string]
        #The event type's name
        $EventTypeName,
        [Parameter()]
        [bool]
        #Whether events are sent
        $Active = $true
    )

    $Body = @{ eventType = $EventType; active = $Active }
    if($PropertyName){ $Body.propertyName = $PropertyName }
    if($ObjectTypeId){ $Body.objectTypeId = $ObjectTypeId }
    if($EventTypeName){ $Body.eventTypeName = $EventTypeName }
    if($PSCmdlet.ShouldProcess("app $AppId", "Subscribe to $EventType")){
        Invoke-HubSpotRestMethod -Uri "app-webhooks/2026-09/$AppId/subscriptions" -Method Post -Body $Body -UseDeveloperApiKey
    }
}
