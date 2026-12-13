function Set-HubSpotSubscriptionStatus {
    <#
    .SYNOPSIS
        Subscribes or unsubscribes contacts from email subscription types
    .DESCRIPTION
        Sets contacts' status for one subscription type (see Get-HubSpotSubscriptionType), or with -UnsubscribeFromAll opts them out of all email.
        A contact who opted out of all email can be resubscribed to a subscription type.
        Contacts are updated in batches of 100.
    .OUTPUTS
        PSCustomObject. The statuses that were set, with subscriberIdString, subscriptionId, status and setStatusSuccessReason.
    .EXAMPLE
        Set-HubSpotSubscriptionStatus -EmailAddress 'jane@example.com' -SubscriptionId 4402916476 -Status Subscribed -LegalBasis CONSENT_WITH_NOTICE -LegalBasisExplanation 'Signed up at our event'
    .EXAMPLE
        'jane@example.com', 'john@example.com' | Set-HubSpotSubscriptionStatus -UnsubscribeFromAll
    .LINK
        https://developers.hubspot.com/docs/api-reference/latest/communication-preferences/guide
    .LINK
        https://developers.hubspot.com/docs/api-reference/latest/communication-preferences/status/update-subscription
    #>
    [CmdletBinding(SupportsShouldProcess, DefaultParameterSetName = 'Subscription')]
    param (
        [Parameter(Mandatory, Position = 0, ValueFromPipeline)]
        [Alias('Email')]
        [string[]]
        #The contacts' email addresses
        $EmailAddress,
        [Parameter(Mandatory, ParameterSetName = 'Subscription')]
        [long]
        #The subscription type's ID
        $SubscriptionId,
        [Parameter(Mandatory, ParameterSetName = 'Subscription')]
        [ValidateSet('Subscribed', 'Unsubscribed', 'NotSpecified')]
        [string]
        #The status to set
        $Status,
        [Parameter(ParameterSetName = 'Subscription')]
        [ValidateSet('CONSENT_WITH_NOTICE', 'LEGITIMATE_INTEREST_CLIENT', 'LEGITIMATE_INTEREST_OTHER', 'LEGITIMATE_INTEREST_PQL', 'NON_GDPR', 'PERFORMANCE_OF_CONTRACT', 'PROCESS_AND_STORE')]
        [string]
        #The legal basis for communicating with the contacts
        $LegalBasis,
        [Parameter(ParameterSetName = 'Subscription')]
        [string]
        #Why the legal basis applies
        $LegalBasisExplanation,
        [Parameter(Mandatory, ParameterSetName = 'All')]
        [switch]
        #Opts the contacts out of all email
        $UnsubscribeFromAll,
        [Parameter(ParameterSetName = 'All')]
        [long]
        #The business unit to unsubscribe the contacts from (Business Units add-on)
        $BusinessUnitId
    )

    begin {
        $All = [System.Collections.Generic.List[string]]::new()
    }

    process {
        $EmailAddress | ForEach-Object { $All.Add($_) }
    }

    end {
        $Action = if($UnsubscribeFromAll){ 'Unsubscribe from all email' }else{ "Set $Status for subscription $SubscriptionId" }
        if(-not $All.Count -or -not $PSCmdlet.ShouldProcess("$($All.Count) contacts", $Action)){ return }
        $State = @{ Subscribed = 'SUBSCRIBED'; Unsubscribed = 'UNSUBSCRIBED'; NotSpecified = 'NOT_SPECIFIED' }[$Status]
        for($Index = 0; $Index -lt $All.Count; $Index += 100){
            $Chunk = $All.GetRange($Index, [Math]::Min(100, $All.Count - $Index))
            if($UnsubscribeFromAll){
                $Query = @{ channel = 'EMAIL'; verbose = $true; businessUnitId = $PSBoundParameters['BusinessUnitId'] }
                (Invoke-HubSpotRestMethod -Uri 'communication-preferences/2026-09/statuses/batch/unsubscribe-all' -Method Post -Query $Query -Body @{ inputs = $Chunk.ToArray() }).results.statuses
            }else{
                $Entrys = @($Chunk | ForEach-Object {
                    $Entry = @{ subscriberIdString = $_; channel = 'EMAIL'; subscriptionId = $SubscriptionId; statusState = $State }
                    if($LegalBasis){ $Entry.legalBasis = $LegalBasis }
                    if($LegalBasisExplanation){ $Entry.legalBasisExplanation = $LegalBasisExplanation }
                    $Entry
                })
                (Invoke-HubSpotRestMethod -Uri 'communication-preferences/2026-09/statuses/batch/write' -Method Post -Body @{ inputs = $Entrys }).results
            }
        }
    }
}
