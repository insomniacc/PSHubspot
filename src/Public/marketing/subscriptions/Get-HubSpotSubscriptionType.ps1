function Get-HubSpotSubscriptionType {
    <#
    .SYNOPSIS
        Retrieves the account's email subscription types
    .DESCRIPTION
        Returns the subscription types contacts can subscribe to or unsubscribe from (e.g Marketing Information), with their IDs for Set-HubSpotSubscriptionStatus.
    .OUTPUTS
        PSCustomObject. Subscription types with id, name, description, purpose, communicationMethod, isActive, isDefault and isInternal.
    .EXAMPLE
        Get-HubSpotSubscriptionType | Where-Object isActive
    .LINK
        https://developers.hubspot.com/docs/api-reference/latest/communication-preferences/guide
    .LINK
        https://developers.hubspot.com/docs/api-reference/latest/communication-preferences/definitions/get-subscription-definitions
    #>
    [CmdletBinding()]
    param (
        [switch]
        #Includes the subscription types' translations
        $IncludeTranslations,
        [long]
        #Returns the subscription types of this business unit (Business Units add-on)
        $BusinessUnitId
    )

    $Query = @{ includeTranslations = [bool]$IncludeTranslations; businessUnitId = $PSBoundParameters['BusinessUnitId'] }
    (Invoke-HubSpotRestMethod -Uri 'communication-preferences/2026-09/definitions' -Query $Query).results
}
