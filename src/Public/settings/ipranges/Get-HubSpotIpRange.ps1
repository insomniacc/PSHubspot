function Get-HubSpotIpRange {
    <#
    .SYNOPSIS
        Retrieves HubSpot's IP ranges
    .DESCRIPTION
        Returns the IP ranges HubSpot's services use, e.g to let HubSpot's calls to your servers through a firewall.
    .OUTPUTS
        PSCustomObject. cidr, direction, service and description. With -Simple, the CIDR strings only.
    .EXAMPLE
        Get-HubSpotIpRange -Service API
    .EXAMPLE
        Get-HubSpotIpRange -Direction EGRESS -Simple
    .LINK
        https://developers.hubspot.com/docs/api-reference/latest/account/ip-ranges/guide
    #>
    [CmdletBinding()]
    param (
        [Parameter()]
        [ValidateSet('INGRESS', 'EGRESS')]
        [string[]]
        #Ranges of these directions, EGRESS for traffic from HubSpot
        $Direction,
        [Parameter()]
        [ValidateSet('API', 'EMAIL', 'DNS', 'WEB_SCRAPING', 'TEST_SERVICE')]
        [string[]]
        #Ranges of these services
        $Service,
        [Parameter()]
        [switch]
        #Returns the CIDR strings only
        $Simple
    )

    $Query = @{ direction = $Direction; service = $Service }
    if($Simple){
        (Invoke-HubSpotRestMethod -Uri 'meta/network-origins/2026-09/ip-ranges/simple' -Query $Query) -split '\r?\n' | Where-Object { $_ }
    }else{
        (Invoke-HubSpotRestMethod -Uri 'meta/network-origins/2026-09/ip-ranges' -Query $Query).results
    }
}
