function New-HubSpotInboundCall {
    <#
    .SYNOPSIS
        Logs a call received by a calling app
    .DESCRIPTION
        Tells HubSpot about an inbound call handled by a calling app, and optionally logs it as a call engagement. Needs an OAuth app.
    .OUTPUTS
        PSCustomObject. The result, including the call engagement when one was created.
    .EXAMPLE
        New-HubSpotInboundCall -ExternalCallId 'abc-1' -FromNumber '+441234567890' -ToNumber '+442071234567' -Status COMPLETED -RecipientUserId 123 -DurationSeconds 95
    .LINK
        https://developers.hubspot.com/docs/api-reference/latest/crm/extensions/calling-extensions/receive-incoming-calls
    #>
    [CmdletBinding(SupportsShouldProcess)]
    param (
        [Parameter(Mandatory)]
        [string]
        #The call's ID in the calling app
        $ExternalCallId,
        [Parameter(Mandatory)]
        [string]
        #The caller's number in E.164 format, e.g +441234567890
        $FromNumber,
        [Parameter(Mandatory)]
        [string]
        #The number called, in E.164 format
        $ToNumber,
        [Parameter(Mandatory)]
        [ValidateSet('BUSY', 'CALLING_CRM_USER', 'CANCELED', 'COMPLETED', 'CONNECTING', 'FAILED', 'HOLD', 'IN_PROGRESS', 'MISSED', 'NO_ANSWER', 'QUEUED', 'RINGING', 'UNKNOWN')]
        [string]
        #The call's final status
        $Status,
        [Parameter(Mandatory)]
        [long[]]
        #The users the call may have been for
        $RecipientUserId,
        [Parameter()]
        [long]
        #The user who answered the call
        $UserId,
        [Parameter()]
        [datetime]
        #When the call started
        $StartedAt,
        [Parameter()]
        [int]
        #How long the call lasted
        $DurationSeconds,
        [Parameter()]
        [hashtable]
        #Properties for the call engagement
        $Properties = @{},
        [Parameter()]
        [switch]
        #Does not log a call engagement
        $NoEngagement
    )

    $Body = @{
        externalCallId            = $ExternalCallId
        fromNumber                = @{ e164Number = $FromNumber; phoneNumberType = 'UNKNOWN' }
        toNumber                  = @{ e164Number = $ToNumber; phoneNumberType = 'UNKNOWN' }
        finalCallStatus           = $Status
        potentialRecipientUserIds = @($RecipientUserId)
        engagementProperties      = $Properties
        createEngagement          = -not $NoEngagement
    }
    if($UserId){ $Body.userId = $UserId }
    if($StartedAt){ $Body.callStartedTimestamp = $StartedAt.ToUniversalTime().ToString('o') }
    if($PSBoundParameters.ContainsKey('DurationSeconds')){ $Body.durationSeconds = $DurationSeconds }

    if($PSCmdlet.ShouldProcess($ExternalCallId, 'Log inbound call')){
        Invoke-HubSpotRestMethod -Uri 'crm/extensions/calling/2026-09/inbound-call' -Method Post -Body $Body
    }
}
