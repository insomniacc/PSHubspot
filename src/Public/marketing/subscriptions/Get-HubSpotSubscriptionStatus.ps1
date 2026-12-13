function Get-HubSpotSubscriptionStatus {
    <#
    .SYNOPSIS
        Retrieves contacts' email subscription statuses
    .DESCRIPTION
        Returns each contact's status for every subscription type (SUBSCRIBED, UNSUBSCRIBED or NOT_SPECIFIED), with the legal basis and its source.
        -UnsubscribedFromAll instead returns whether the contacts have opted out of all email: only contacts that have are returned.
        Contacts are read in batches of 100; an address HubSpot doesn't know is written as an error.
    .OUTPUTS
        PSCustomObject. Statuses with subscriberIdString, subscriptionId, subscriptionName, status, legalBasis, source and timestamp, or with -UnsubscribedFromAll, wideStatusType, status and timestamp.
    .EXAMPLE
        Get-HubSpotSubscriptionStatus -EmailAddress 'jane@example.com'
    .EXAMPLE
        'jane@example.com', 'john@example.com' | Get-HubSpotSubscriptionStatus -UnsubscribedFromAll
    .LINK
        https://developers.hubspot.com/docs/api-reference/latest/communication-preferences/guide
    .LINK
        https://developers.hubspot.com/docs/api-reference/latest/communication-preferences/status/batch/get-subscriptions
    #>
    [CmdletBinding()]
    param (
        [Parameter(Mandatory, Position = 0, ValueFromPipeline)]
        [Alias('Email')]
        [string[]]
        #The contacts' email addresses
        $EmailAddress,
        [switch]
        #Returns whether the contacts have opted out of all email instead
        $UnsubscribedFromAll,
        [long]
        #The business unit to check (Business Units add-on)
        $BusinessUnitId
    )

    begin {
        $All = [System.Collections.Generic.List[string]]::new()
    }

    process {
        $EmailAddress | ForEach-Object { $All.Add($_) }
    }

    end {
        $Uri = if($UnsubscribedFromAll){ 'communication-preferences/2026-09/statuses/batch/unsubscribe-all/read' }else{ 'communication-preferences/2026-09/statuses/batch/read' }
        $Query = @{ channel = 'EMAIL'; businessUnitId = $PSBoundParameters['BusinessUnitId'] }
        for($Index = 0; $Index -lt $All.Count; $Index += 100){
            $Body = @{ inputs = $All.GetRange($Index, [Math]::Min(100, $All.Count - $Index)).ToArray() }
            $Response = Invoke-HubSpotRestMethod -Uri $Uri -Method Post -Query $Query -Body $Body
            if($UnsubscribedFromAll){ $Response.results.wideStatuses }else{ $Response.results.statuses }
        }
    }
}
