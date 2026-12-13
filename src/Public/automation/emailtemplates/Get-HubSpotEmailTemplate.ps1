function Get-HubSpotEmailTemplate {
    <#
    .SYNOPSIS
        Retrieves sales email templates
    .DESCRIPTION
        Lists the sales email templates (used in sequences and one to one emails) or returns one by ID.
        These APIs need user-level access: OAuth apps only, private apps and service keys are refused.
    .OUTPUTS
        PSCustomObject. Templates with id, name, subject, body, folderId, ownerId, createdAt and updatedAt.
    .EXAMPLE
        Get-HubSpotEmailTemplate | Where-Object name -like '*follow up*'
    .LINK
        https://developers.hubspot.com/docs/api-reference/latest/automation/email-templates/guide
    .LINK
        https://developers.hubspot.com/docs/api-reference/latest/automation/email-templates/retrieve-email-templates
    #>
    [CmdletBinding(DefaultParameterSetName = 'List')]
    param (
        [Parameter(Mandatory, Position = 0, ParameterSetName = 'Id', ValueFromPipelineByPropertyName)]
        [Alias('id')]
        [string]
        #The template's ID
        $TemplateId,
        [Parameter(ParameterSetName = 'List')]
        [int]
        #The maximum number of templates to return
        $Limit = 0
    )

    process {
        if($TemplateId){
            Invoke-HubSpotRestMethod -Uri "automation/email-templates/2026-09/$TemplateId"
        }else{
            Invoke-HubSpotRestMethod -Uri 'automation/email-templates/2026-09' -Query @{ limit = 100 } -Paginate -Limit $Limit
        }
    }
}
