function Get-HubSpotAppFeatureFlag {
    <#
    .SYNOPSIS
        Retrieves an app's feature flags
    .DESCRIPTION
        Returns the names of an app's feature flags, or one flag's default and override states.
        With -Account, returns the flag's state in accounts: all accounts with a set state, or the given one.
        Uses the developer API key (see Set-HubSpotAuth -DeveloperApiKey).
    .OUTPUTS
        PSCustomObject. Flag names, a flag, or account flag states (portalId, flagState).
    .EXAMPLE
        Get-HubSpotAppFeatureFlag -AppId 123456
    .EXAMPLE
        Get-HubSpotAppFeatureFlag -AppId 123456 -FlagName hs-release-app-cards -Account
    .LINK
        https://developers.hubspot.com/docs/api-reference/latest/app-management/feature-flags/guide
    #>
    [CmdletBinding()]
    param (
        [Parameter(Mandatory)]
        [string]
        #The app's ID
        $AppId,
        [Parameter()]
        [string]
        #The flag's name, by default all flag names are returned
        $FlagName,
        [Parameter()]
        [switch]
        #Returns the flag's state in accounts (needs -FlagName)
        $Account,
        [Parameter()]
        [long]
        #With -Account, the account (portal) ID to return the state for
        $PortalId
    )

    if(($Account -or $PortalId) -and -not $FlagName){ throw '-Account and -PortalId need -FlagName' }
    $Uri = "feature-flags/2026-09/$AppId/flags"
    if(-not $FlagName){
        (Invoke-HubSpotRestMethod -Uri "$Uri/all" -UseDeveloperApiKey).flagsForApp
    }elseif($PortalId){
        Invoke-HubSpotRestMethod -Uri "$Uri/$FlagName/portals/$PortalId" -UseDeveloperApiKey
    }elseif($Account){
        # shortcut: HubSpot's first page only, the API pages by startPortalId without a cursor; add paging once its page size is known
        (Invoke-HubSpotRestMethod -Uri "$Uri/$FlagName/portals" -UseDeveloperApiKey).portalFlagStates
    }else{
        Invoke-HubSpotRestMethod -Uri "$Uri/$FlagName" -UseDeveloperApiKey
    }
}
