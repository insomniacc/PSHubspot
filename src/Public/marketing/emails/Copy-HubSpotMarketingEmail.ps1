function Copy-HubSpotMarketingEmail {
    <#
    .SYNOPSIS
        Clones a marketing email
    .DESCRIPTION
        Creates a draft copy of a marketing email, optionally in another language.
    .OUTPUTS
        PSCustomObject. The new email.
    .EXAMPLE
        Copy-HubSpotMarketingEmail -EmailId 123 -Name 'April newsletter'
    .LINK
        https://developers.hubspot.com/docs/api-reference/latest/marketing/marketing-emails/emails/create-clone
    #>
    [CmdletBinding(SupportsShouldProcess)]
    param (
        [Parameter(Mandatory, ValueFromPipelineByPropertyName)]
        [Alias('id')]
        [string]
        #The ID of the email to copy
        $EmailId,
        [Parameter()]
        [string]
        #The copy's name
        $Name,
        [Parameter()]
        [string]
        #The copy's language, e.g fr
        $Language
    )

    process {
        $Body = @{ id = $EmailId }
        if($Name){ $Body.cloneName = $Name }
        if($Language){ $Body.language = $Language }
        if($PSCmdlet.ShouldProcess("marketing email $EmailId", 'Clone')){
            Invoke-HubSpotRestMethod -Uri 'marketing/emails/2026-09/clone' -Method Post -Body $Body
        }
    }
}
