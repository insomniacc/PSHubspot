function Set-HubSpotMarketingEmail {
    <#
    .SYNOPSIS
        Updates a marketing email
    .DESCRIPTION
        Updates a marketing email's fields. For published emails, -Draft changes only the draft, which goes live on the next Publish-HubSpotMarketingEmail.
    .OUTPUTS
        PSCustomObject. The email, or its draft.
    .EXAMPLE
        Set-HubSpotMarketingEmail -EmailId 123 -Subject 'News for April'
    .EXAMPLE
        Set-HubSpotMarketingEmail -EmailId 123 -Draft -Properties @{ content = @{ widgets = @{} } }
    .LINK
        https://developers.hubspot.com/docs/api-reference/latest/marketing/marketing-emails/emails/update-email
    #>
    [CmdletBinding(SupportsShouldProcess)]
    param (
        [Parameter(Mandatory, ValueFromPipelineByPropertyName)]
        [Alias('id')]
        [string]
        #The email's ID
        $EmailId,
        [Parameter()]
        [string]
        #The email's internal name
        $Name,
        [Parameter()]
        [string]
        #The email's subject line
        $Subject,
        [Parameter()]
        [hashtable]
        #Other fields of the email
        $Properties = @{},
        [Parameter()]
        [switch]
        #Changes the draft instead of the email
        $Draft
    )

    process {
        $Body = $Properties.Clone()
        if($Name){ $Body.name = $Name }
        if($Subject){ $Body.subject = $Subject }
        $Uri = "marketing/emails/2026-09/$EmailId$(if($Draft){ '/draft' })"
        if($PSCmdlet.ShouldProcess("marketing email $EmailId", 'Update')){
            Invoke-HubSpotRestMethod -Uri $Uri -Method Patch -Body $Body
        }
    }
}
