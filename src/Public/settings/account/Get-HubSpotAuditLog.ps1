function Get-HubSpotAuditLog {
    <#
    .SYNOPSIS
        Retrieves the account's audit logs, logins or security activity
    .DESCRIPTION
        Returns what users did in the account (Audit, Enterprise accounts), user logins (Login), or security related activity such as exports and permission changes (Security), newest first.
    .OUTPUTS
        PSCustomObject. The log entries.
    .EXAMPLE
        Get-HubSpotAuditLog -Type Login -Limit 20
    .EXAMPLE
        Get-HubSpotAuditLog -Type Security -After (Get-Date).AddDays(-7) -UserId 123
    .LINK
        https://developers.hubspot.com/docs/api-reference/latest/account/audit-logs/guide
    #>
    [CmdletBinding()]
    param (
        [Parameter(Position = 0)]
        [ValidateSet('Audit', 'Login', 'Security')]
        [string]
        #Which log to return
        $Type = 'Audit',
        [Parameter()]
        [long[]]
        #Only returns entries of these users (one user for Login and Security)
        $UserId,
        [Parameter()]
        [datetime]
        #Only returns entries after this time (Audit and Security)
        $After,
        [Parameter()]
        [datetime]
        #Only returns entries before this time (Audit and Security)
        $Before,
        [Parameter()]
        [int]
        #The maximum number of entries to return
        $Limit = 0
    )

    if($Type -ne 'Audit' -and @($UserId).Count -gt 1){ throw "-Type $Type takes one -UserId" }
    $Query = @{ limit = 100 }
    switch($Type){
        'Audit' {
            $Query.actingUserId = $UserId
            if($After){ $Query.occurredAfter = $After.ToUniversalTime().ToString('o') }
            if($Before){ $Query.occurredBefore = $Before.ToUniversalTime().ToString('o') }
        }
        'Login' { $Query.userId = $UserId }
        'Security' {
            $Query.userId = $UserId
            if($After){ $Query.fromTimestamp = ([DateTimeOffset]$After).ToUnixTimeMilliseconds() }
            if($Before){ $Query.toTimestamp = ([DateTimeOffset]$Before).ToUnixTimeMilliseconds() }
        }
    }
    $Path = @{ Audit = 'audit-logs'; Login = 'login'; Security = 'security' }[$Type]
    Invoke-HubSpotRestMethod -Uri "account-info/2026-09/activity/$Path" -Query $Query -Paginate -Limit $Limit
}
