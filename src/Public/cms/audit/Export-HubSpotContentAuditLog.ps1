function Export-HubSpotContentAuditLog {
    <#
    .SYNOPSIS
        Emails an export of the CMS content audit log
    .DESCRIPTION
        Starts an export of the CMS content audit log in the background; HubSpot sends the file to the recipient users.
    .OUTPUTS
        None.
    .EXAMPLE
        Export-HubSpotContentAuditLog -Email 'admin@example.com' -RecipientUserId (Get-HubSpotUser -Email 'admin@example.com').id -Format XLSX
    .LINK
        https://developers.hubspot.com/docs/api-reference/latest/cms/content-audit/export-content-audit
    #>
    [CmdletBinding(SupportsShouldProcess)]
    param (
        [Parameter(Mandatory)]
        [string]
        #The email address notified about the export
        $Email,
        [Parameter(Mandatory)]
        [long[]]
        #The users who receive the file
        $RecipientUserId,
        [ValidateSet('CSV', 'XLSX', 'XLS')]
        [string]
        #The file's format
        $Format = 'CSV',
        [string[]]
        #Only exports events on these object types
        $ObjectType,
        [switch]
        #Marks the file as sensitive
        $Sensitive
    )

    $Body = @{
        email = $Email; recipientUserIds = $RecipientUserId; format = $Format; shouldMarkExportFileAsSensitive = [bool]$Sensitive
        portalId = (Get-HubSpotAccount).portalId
        #? Required, but the spec doesn't say what it holds: HubSpot accepts any value
        type = ''
    }
    if($ObjectType){ $Body.filters = @{ objectType = $ObjectType } }
    if($PSCmdlet.ShouldProcess('CMS content audit log', "Export to $Email")){
        Invoke-HubSpotRestMethod -Uri 'cms/audit-logs/2026-09/export' -Method Post -Body $Body
    }
}
