function New-HubSpotEmailTemplate {
    <#
    .SYNOPSIS
        Creates a sales email template
    .DESCRIPTION
        Creates a sales email template, for sequences and one to one emails. OAuth apps only, like the other email template APIs.
    .OUTPUTS
        PSCustomObject. The template.
    .EXAMPLE
        New-HubSpotEmailTemplate -Name 'Intro' -Subject 'Hello {{contact.firstname}}' -Body '<p>Nice to meet you.</p>'
    .LINK
        https://developers.hubspot.com/docs/api-reference/latest/automation/email-templates/create-email-template
    #>
    [CmdletBinding(SupportsShouldProcess)]
    param (
        [Parameter(Mandatory, Position = 0)]
        [string]
        #The template's name
        $Name,
        [Parameter(Mandatory)]
        [string]
        #The email's body (HTML)
        $Body,
        [string]
        #The email's subject
        $Subject,
        [string]
        #The folder to put the template in
        $FolderId
    )

    $Template = @{ name = $Name; body = $Body }
    if($Subject){ $Template.subject = $Subject }
    if($FolderId){ $Template.folderId = $FolderId }
    if($PSCmdlet.ShouldProcess($Name, 'Create email template')){
        Invoke-HubSpotRestMethod -Uri 'automation/email-templates/2026-09' -Method Post -Body $Template
    }
}
