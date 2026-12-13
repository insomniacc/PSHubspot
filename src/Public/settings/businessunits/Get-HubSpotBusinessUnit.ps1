function Get-HubSpotBusinessUnit {
    <#
    .SYNOPSIS
        Retrieves the business units (brands) of a user
    .DESCRIPTION
        Returns the business units a user belongs to. Needs the Business Units (Brands) add-on.
    .OUTPUTS
        PSCustomObject. Business units with id, name and the requested properties.
    .EXAMPLE
        Get-HubSpotBusinessUnit -UserId 123 -Properties logoMetadata
    .LINK
        https://developers.hubspot.com/docs/api-reference/latest/account/brands/guide
    #>
    [CmdletBinding()]
    param (
        [Parameter(Mandatory, ValueFromPipelineByPropertyName)]
        [string]
        #The user's ID
        $UserId,
        [Parameter()]
        [string[]]
        #Only returns business units with these names
        $Name,
        [Parameter()]
        [string[]]
        #Business unit properties to return, e.g logoMetadata
        $Properties
    )

    process {
        (Invoke-HubSpotRestMethod -Uri "business-units/public/2026-09/business-units/user/$UserId" -Query @{ name = $Name; properties = $Properties }).results
    }
}
