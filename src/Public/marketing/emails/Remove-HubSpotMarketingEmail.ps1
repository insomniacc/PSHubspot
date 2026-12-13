function Remove-HubSpotMarketingEmail {
    <#
    .SYNOPSIS
        Deletes a marketing email
    .DESCRIPTION
        Deletes (archives) a marketing email.
    .OUTPUTS
        None.
    .EXAMPLE
        Get-HubSpotMarketingEmail -Type BATCH_EMAIL -IsPublished $false | Where-Object name -like 'Test*' | Remove-HubSpotMarketingEmail
    .LINK
        https://developers.hubspot.com/docs/api-reference/latest/marketing/marketing-emails/emails/delete-email
    #>
    [CmdletBinding(SupportsShouldProcess, ConfirmImpact = 'High')]
    param (
        [Parameter(Mandatory, ValueFromPipelineByPropertyName)]
        [Alias('id')]
        [string]
        #The email's ID
        $EmailId
    )

    process {
        if($PSCmdlet.ShouldProcess("marketing email $EmailId", 'Delete')){
            $null = Invoke-HubSpotRestMethod -Uri "marketing/emails/2026-09/$EmailId" -Method Delete
        }
    }
}
