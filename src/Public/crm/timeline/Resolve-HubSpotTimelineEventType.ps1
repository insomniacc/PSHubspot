function Resolve-HubSpotTimelineEventType {
    <#
    .SYNOPSIS
        Finds the app and event type IDs of a developer project's timeline events
    .DESCRIPTION
        Resolves a developer project's timeline event types to their IDs. Uses the developer API key (see Set-HubSpotAuth -DeveloperApiKey).
    .OUTPUTS
        PSCustomObject. The resolved app and event types.
    .EXAMPLE
        Resolve-HubSpotTimelineEventType -DeveloperSymbol 'acme' -ProjectName 'orders-app'
    .LINK
        https://developers.hubspot.com/docs/api-reference/legacy/crm/extensions/timeline/guide
    #>
    [CmdletBinding()]
    param (
        [Parameter(Mandatory)]
        [string]
        #The developer account's symbol
        $DeveloperSymbol,
        [Parameter(Mandatory)]
        [string]
        #The project's name
        $ProjectName
    )

    Invoke-HubSpotRestMethod -Uri 'integrators/timeline/2026-09/types/projects' -Method Post -Body @{ developerSymbol = $DeveloperSymbol; projectName = $ProjectName } -UseDeveloperApiKey
}
