function Set-HubSpotAppFeatureFlag {
    <#
    .SYNOPSIS
        Sets an app's feature flag
    .DESCRIPTION
        Sets a feature flag's default state (and optionally an override for every account), or with -PortalId its state in given accounts.
        Uses the developer API key (see Set-HubSpotAuth -DeveloperApiKey).
    .OUTPUTS
        PSCustomObject. The flag, or the accounts' flag states.
    .EXAMPLE
        Set-HubSpotAppFeatureFlag -AppId 123456 -FlagName hs-release-app-cards -DefaultState OFF
    .EXAMPLE
        Set-HubSpotAppFeatureFlag -AppId 123456 -FlagName hs-release-app-cards -PortalId 111, 222 -State ON
    .LINK
        https://developers.hubspot.com/docs/api-reference/latest/app-management/feature-flags/guide
    #>
    [CmdletBinding(SupportsShouldProcess, DefaultParameterSetName = 'Flag')]
    param (
        [Parameter(Mandatory)]
        [string]
        #The app's ID
        $AppId,
        [Parameter(Mandatory)]
        [string]
        #The flag's name
        $FlagName,
        [Parameter(Mandatory, ParameterSetName = 'Flag')]
        [ValidateSet('ON', 'OFF', 'ABSENT')]
        [string]
        #The flag's state in accounts without their own state
        $DefaultState,
        [Parameter(ParameterSetName = 'Flag')]
        [ValidateSet('ON', 'OFF', 'ABSENT')]
        [string]
        #A state for every account, overriding their own states
        $OverrideState,
        [Parameter(Mandatory, ParameterSetName = 'Account')]
        [long[]]
        #The account (portal) IDs to set the state in
        $PortalId,
        [Parameter(Mandatory, ParameterSetName = 'Account')]
        [ValidateSet('ON', 'OFF', 'ABSENT')]
        [string]
        #The flag's state in the accounts
        $State
    )

    $Uri = "feature-flags/2026-09/$AppId/flags/$FlagName"
    if($PortalId){
        if($PSCmdlet.ShouldProcess("flag $FlagName", "Set $State in $($PortalId.Count) accounts")){
            (Invoke-HubSpotRestMethod -Uri "$Uri/portals/batch/upsert" -Method Post -Body @{ portalStates = @($PortalId | ForEach-Object { @{ portalId = $_; flagState = $State } }) } -UseDeveloperApiKey).portalFlagStates
        }
    }elseif($PSCmdlet.ShouldProcess("flag $FlagName", "Set default $DefaultState")){
        $Body = @{ defaultState = $DefaultState }
        if($OverrideState){ $Body.overrideState = $OverrideState }
        Invoke-HubSpotRestMethod -Uri $Uri -Method Put -Body $Body -UseDeveloperApiKey
    }
}
