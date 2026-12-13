function Get-HubSpotUrlMapping {
    <#
    .SYNOPSIS
        Retrieves URL mappings
    .DESCRIPTION
        Returns the account's URL mappings, or one by ID. URL mappings are the URL redirects (see Get-HubSpotUrlRedirect) with more internal fields, e.g isActive, lastUsedAt and note.
    .OUTPUTS
        PSCustomObject. Mappings with id, routePrefix, destination, redirectStyle, isActive and their matching options.
    .EXAMPLE
        Get-HubSpotUrlMapping | Where-Object { -not $_.lastUsedAt }
    .LINK
        https://developers.hubspot.com/docs/api-reference/latest/cms/url-mappings/get-url-mappings
    #>
    [CmdletBinding()]
    param (
        [Parameter(Position = 0, ValueFromPipelineByPropertyName)]
        [Alias('id')]
        [string]
        #The mapping's ID, by default all mappings are returned
        $MappingId
    )

    process {
        if($MappingId){
            Invoke-HubSpotRestMethod -Uri "url-mappings/2026-09/url-mappings/$MappingId"
        }else{
            (Invoke-HubSpotRestMethod -Uri 'url-mappings/2026-09/url-mappings').objects
        }
    }
}
