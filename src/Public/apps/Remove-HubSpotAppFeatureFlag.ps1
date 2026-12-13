function Remove-HubSpotAppFeatureFlag {
    <#
    .SYNOPSIS
        Deletes an app's feature flag, or its state in accounts
    .DESCRIPTION
        Deletes a feature flag, or with -PortalId only its state in the given accounts (they then get the default state).
        Uses the developer API key (see Set-HubSpotAuth -DeveloperApiKey).
    .OUTPUTS
        PSCustomObject. The deleted flag, or the accounts' flag states.
    .EXAMPLE
        Remove-HubSpotAppFeatureFlag -AppId 123456 -FlagName hs-release-app-cards -PortalId 111
    .LINK
        https://developers.hubspot.com/docs/api-reference/latest/app-management/feature-flags/guide
    #>
    [CmdletBinding(SupportsShouldProcess, ConfirmImpact = 'High')]
    param (
        [Parameter(Mandatory)]
        [string]
        #The app's ID
        $AppId,
        [Parameter(Mandatory)]
        [string]
        #The flag's name
        $FlagName,
        [Parameter()]
        [long[]]
        #The account (portal) IDs to delete the flag's state in, instead of deleting the flag
        $PortalId
    )

    $Uri = "feature-flags/2026-09/$AppId/flags/$FlagName"
    if($PortalId){
        if($PSCmdlet.ShouldProcess("flag $FlagName", "Delete the state in $($PortalId.Count) accounts")){
            (Invoke-HubSpotRestMethod -Uri "$Uri/portals/batch/delete" -Method Post -Body @{ portalIds = @($PortalId) } -UseDeveloperApiKey).portalFlagStates
        }
    }elseif($PSCmdlet.ShouldProcess("flag $FlagName", 'Delete')){
        Invoke-HubSpotRestMethod -Uri $Uri -Method Delete -UseDeveloperApiKey
    }
}
