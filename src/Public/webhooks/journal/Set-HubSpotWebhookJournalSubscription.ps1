function Set-HubSpotWebhookJournalSubscription {
    <#
    .SYNOPSIS
        Creates or updates a subscription of an app's webhooks journal
    .DESCRIPTION
        Sets which events of an account are written to the journal. HubSpot updates the subscription with the same type, object type and account, or creates one.
        OBJECT subscriptions take -ObjectTypeId, -Actions, -ObjectIds and -Properties; ASSOCIATION ones -ObjectTypeId, -Actions, -ObjectIds and -AssociatedObjectTypeIds; LIST_MEMBERSHIP ones -Actions, -ListIds and -ObjectIds; GDPR_PRIVACY_DELETION ones -ObjectTypeId and -Actions; APP_LIFECYCLE_EVENT ones -EventTypeId and -Properties.
        Uses the access token of the app (client credentials grant, see Set-HubSpotAuth) with the developer.webhooks_journal scopes.
    .OUTPUTS
        PSCustomObject. The subscription.
    .EXAMPLE
        Set-HubSpotWebhookJournalSubscription -Type OBJECT -PortalId 123456 -ObjectTypeId 0-1 -Actions CREATE, UPDATE -Properties email, lifecyclestage
        Writes contact creations and changes to email or lifecycle stage to the journal
    .LINK
        https://developers.hubspot.com/docs/api-reference/latest/webhooks-journal/subscriptions/guide
    #>
    [CmdletBinding(SupportsShouldProcess)]
    param (
        [Parameter(Mandatory, Position = 0)]
        [ValidateSet('OBJECT', 'ASSOCIATION', 'LIST_MEMBERSHIP', 'GDPR_PRIVACY_DELETION', 'APP_LIFECYCLE_EVENT')]
        [string]
        #The subscription type
        $Type,
        [Parameter()]
        [string]
        #The HubSpot account
        $PortalId,
        [Parameter()]
        [string]
        #The object type ID, e.g 0-1 for contacts
        $ObjectTypeId,
        [Parameter()]
        [ValidateSet('CREATE', 'UPDATE', 'DELETE', 'MERGE', 'RESTORE', 'MERGE_REVERT', 'ASSOCIATION_ADDED', 'ASSOCIATION_REMOVED', 'SNAPSHOT', 'APP_INSTALL', 'APP_UNINSTALL', 'ADDED_TO_LIST', 'REMOVED_FROM_LIST', 'GDPR_DELETE')]
        [string[]]
        #The actions to write to the journal
        $Actions,
        [Parameter()]
        [string[]]
        #Only these records, by default all
        $ObjectIds = @(),
        [Parameter()]
        [string[]]
        #The properties whose changes are written
        $Properties = @(),
        [Parameter()]
        [string[]]
        #The associated object types, for ASSOCIATION subscriptions
        $AssociatedObjectTypeIds = @(),
        [Parameter()]
        [string[]]
        #The lists, for LIST_MEMBERSHIP subscriptions
        $ListIds = @(),
        [Parameter()]
        [string]
        #The app lifecycle event type, for APP_LIFECYCLE_EVENT subscriptions
        $EventTypeId
    )

    $Fields = @{
        OBJECT                = 'portalId', 'objectTypeId', 'actions', 'objectIds', 'properties'
        ASSOCIATION           = 'portalId', 'objectTypeId', 'actions', 'objectIds', 'associatedObjectTypeIds'
        LIST_MEMBERSHIP       = 'portalId', 'actions', 'listIds', 'objectIds'
        GDPR_PRIVACY_DELETION = 'portalId', 'objectTypeId', 'actions'
        APP_LIFECYCLE_EVENT   = 'eventTypeId', 'properties'
    }[$Type]
    $Values = @{ portalId = $PortalId; objectTypeId = $ObjectTypeId; actions = @($Actions); objectIds = @($ObjectIds); properties = @($Properties); associatedObjectTypeIds = @($AssociatedObjectTypeIds); listIds = @($ListIds); eventTypeId = $EventTypeId }
    $Body = @{ subscriptionType = $Type }
    foreach($Field in $Fields){ $Body[$Field] = $Values[$Field] }
    if($PSCmdlet.ShouldProcess("$Type journal subscription", 'Set')){
        Invoke-HubSpotRestMethod -Uri 'webhooks-journal/subscriptions/2026-09' -Method Post -Body $Body
    }
}
