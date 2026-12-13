function Set-HubSpotEmailTemplate {
    <#
    .SYNOPSIS
        Updates a sales email template
    .DESCRIPTION
        Changes a sales email template's name, subject, body or folder; other fields are kept. OAuth apps only, like the other email template APIs.
    .OUTPUTS
        PSCustomObject. The template.
    .EXAMPLE
        Set-HubSpotEmailTemplate -TemplateId 123 -Subject 'Following up'
    .LINK
        https://developers.hubspot.com/docs/api-reference/latest/automation/email-templates/update-email-template
    #>
    [CmdletBinding(SupportsShouldProcess)]
    param (
        [Parameter(Mandatory, Position = 0, ValueFromPipelineByPropertyName)]
        [Alias('id')]
        [string]
        #The template's ID
        $TemplateId,
        [string]
        #The template's name
        $Name,
        [string]
        #The email's subject
        $Subject,
        [string]
        #The email's body (HTML)
        $Body,
        [string]
        #The folder to move the template to
        $FolderId
    )

    process {
        $Template = @{}
        if($Name){ $Template.name = $Name }
        if($Subject){ $Template.subject = $Subject }
        if($Body){ $Template.body = $Body }
        if($FolderId){ $Template.folderId = $FolderId }
        if($PSCmdlet.ShouldProcess($TemplateId, 'Update email template')){
            Invoke-HubSpotRestMethod -Uri "automation/email-templates/2026-09/$TemplateId" -Method Patch -Body $Template
        }
    }
}
