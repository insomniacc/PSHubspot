function Remove-HubSpotUrlMapping {
    <#
    .SYNOPSIS
        Deletes a URL mapping
    .DESCRIPTION
        Deletes a URL mapping (and so the URL redirect it is).
    .OUTPUTS
        None.
    .EXAMPLE
        Remove-HubSpotUrlMapping -MappingId 537513344193
    .LINK
        https://developers.hubspot.com/docs/api-reference/latest/cms/url-mappings/delete-url-mapping
    #>
    [CmdletBinding(SupportsShouldProcess, ConfirmImpact = 'High')]
    param (
        [Parameter(Mandatory, Position = 0, ValueFromPipelineByPropertyName)]
        [Alias('id')]
        [string]
        #The mapping's ID
        $MappingId
    )

    process {
        if($PSCmdlet.ShouldProcess("URL mapping $MappingId", 'Delete')){
            Invoke-HubSpotRestMethod -Uri "url-mappings/2026-09/url-mappings/$MappingId" -Method Delete
        }
    }
}
