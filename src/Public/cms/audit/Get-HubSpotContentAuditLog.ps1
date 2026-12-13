function Get-HubSpotContentAuditLog {
    <#
    .SYNOPSIS
        Retrieves the CMS content audit log
    .DESCRIPTION
        Returns who created, updated, unpublished or deleted CMS content (pages, blog posts, emails, templates...), newest first.
    .OUTPUTS
        PSCustomObject. Events with event, objectType, objectId, objectName, userId, fullName and timestamp.
    .EXAMPLE
        Get-HubSpotContentAuditLog -EventType DELETED -Before (Get-Date).AddDays(-1) -Limit 50
    .LINK
        https://developers.hubspot.com/docs/api-reference/latest/cms/content-audit/guide
    #>
    [CmdletBinding()]
    param (
        [string[]]
        #Only returns these events, e.g CREATED, UPDATED, UNPUBLISHED, DELETED
        $EventType,
        [string[]]
        #Only returns events on these object types, e.g BLOG_POST, LANDING_PAGE, EMAIL
        $ObjectType,
        [string[]]
        #Only returns events on these objects
        $ObjectId,
        [string[]]
        #Only returns events by these users
        $UserId,
        [datetime]
        #Only returns events before this time
        $Before,
        [int]
        #The maximum number of events to return
        $Limit = 0
    )

    $Query = @{ eventType = $EventType; objectType = $ObjectType; objectId = $ObjectId; userId = $UserId; limit = 100 }
    if($Before){ $Query.before = ([DateTimeOffset]$Before).ToUnixTimeMilliseconds() }
    Invoke-HubSpotRestMethod -Uri 'cms/audit-logs/2026-09' -Query $Query -Paginate -Limit $Limit
}
