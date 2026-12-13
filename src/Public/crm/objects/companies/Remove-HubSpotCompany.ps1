function Remove-HubSpotCompany {
    <#
    .SYNOPSIS
        Archives (deletes) a record in HubSpot companies
    .DESCRIPTION
        Moves a record to the recycle bin (restorable for 90 days), or permanently deletes it with -GDPR.
    .NOTES
        Uses Remove-HubSpotObject as a template function, with -ObjectType companies.
    .EXAMPLE
        Remove-HubSpotCompany -Id 123
    .LINK
        https://developers.hubspot.com/docs/api-reference/latest/crm/objects/companies/guide
    #>
    [Diagnostics.CodeAnalysis.SuppressMessageAttribute('PSShouldProcess', '')]
    [CmdletBinding(SupportsShouldProcess, ConfirmImpact = 'High', DefaultParameterSetName = 'Archive')]
    param ()
    DynamicParam { Import-HubSpotTemplateParameter Remove-HubSpotObject }

    process {
        Remove-HubSpotObject -ObjectType 'companies' @PSBoundParameters
    }
}