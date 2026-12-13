function New-HubSpotAssociationReport {
    <#
    .SYNOPSIS
        Requests a report of records close to the association limits
    .DESCRIPTION
        Starts a report of records that are at or near HubSpot's limit on associations. The report is emailed to the user.
    .OUTPUTS
        PSCustomObject. The report request.
    .EXAMPLE
        New-HubSpotAssociationReport -UserId 12345
    .LINK
        https://developers.hubspot.com/docs/api-reference/latest/crm/associations/associate-records/guide
    #>
    [CmdletBinding(SupportsShouldProcess)]
    param (
        [Parameter(Mandatory)]
        [string]
        #The ID of the HubSpot user the report is sent to
        $UserId
    )

    if($PSCmdlet.ShouldProcess("User $UserId", 'Request association usage report')){
        Invoke-HubSpotRestMethod -Uri "crm/associations/2026-09/usage/high-usage-report/$UserId" -Method Post
    }
}
