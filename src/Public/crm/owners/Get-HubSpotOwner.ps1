function Get-HubSpotOwner {
    <#
    .SYNOPSIS
        Retrieves owners
    .DESCRIPTION
        Returns the users that can own records (hubspot_owner_id), or one owner by owner ID or user ID.
    .OUTPUTS
        PSCustomObject. Owners with id, email, firstName, lastName, userId and teams.
    .EXAMPLE
        Get-HubSpotOwner
    .EXAMPLE
        Get-HubSpotOwner -Email jane@example.com
    .EXAMPLE
        Get-HubSpotOwner -Id 12345 -IdProperty userId
    .LINK
        https://developers.hubspot.com/docs/api-reference/latest/crm/owners/guide
    #>
    [CmdletBinding(DefaultParameterSetName = 'List')]
    param (
        [Parameter(Mandatory, ParameterSetName = 'Id', ValueFromPipelineByPropertyName)]
        [Alias('hubspot_owner_id')]
        [string]
        #The owner's ID, or user ID with -IdProperty userId
        $Id,
        [Parameter(ParameterSetName = 'Id')]
        [ValidateSet('id', 'userId')]
        [string]
        #What -Id holds, by default the owner ID
        $IdProperty,
        [Parameter(ParameterSetName = 'List')]
        [string]
        #Only returns the owner with this email address
        $Email,
        [Parameter()]
        [switch]
        #Returns archived (deactivated) owners instead
        $Archived,
        [Parameter(ParameterSetName = 'List')]
        [int]
        #The maximum number of owners to return
        $Limit
    )

    process {
        if($Id){
            $Query = @{ archived = $Archived.IsPresent }
            if($IdProperty){ $Query.idProperty = $IdProperty }
            Invoke-HubSpotRestMethod -Uri "crm/owners/2026-09/$Id" -Query $Query
        }else{
            $Query = @{ limit = 500; archived = $Archived.IsPresent; email = $Email }
            Invoke-HubSpotRestMethod -Uri 'crm/owners/2026-09' -Query $Query -Paginate -Limit $Limit
        }
    }
}
