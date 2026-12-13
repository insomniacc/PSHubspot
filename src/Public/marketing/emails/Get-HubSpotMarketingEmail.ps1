function Get-HubSpotMarketingEmail {
    <#
    .SYNOPSIS
        Retrieves marketing emails
    .DESCRIPTION
        Returns marketing emails, filtered by type, campaign, publish state or dates, or one email.
        With -EmailId, -Draft returns the email's draft (unpublished changes) and -Variation its A/B test variation.
    .OUTPUTS
        PSCustomObject. Marketing emails.
    .EXAMPLE
        Get-HubSpotMarketingEmail -Type BATCH_EMAIL -IsPublished $true -IncludeStats
    .EXAMPLE
        Get-HubSpotMarketingEmail -EmailId 123 -Draft
    .LINK
        https://developers.hubspot.com/docs/api-reference/latest/marketing/marketing-emails/guide
    #>
    [CmdletBinding(DefaultParameterSetName = 'List')]
    param (
        [Parameter(Mandatory, ParameterSetName = 'Id', ValueFromPipelineByPropertyName)]
        [Alias('id')]
        [string]
        #The email's ID
        $EmailId,
        [Parameter(ParameterSetName = 'Id')]
        [switch]
        #Returns the email's draft
        $Draft,
        [Parameter(ParameterSetName = 'Id')]
        [switch]
        #Returns the email's A/B test variation
        $Variation,
        [Parameter(ParameterSetName = 'List')]
        [string]
        #Only returns emails of this type, e.g BATCH_EMAIL or AUTOMATED_EMAIL
        $Type,
        [Parameter(ParameterSetName = 'List')]
        [string]
        #Only returns emails of this campaign (its GUID)
        $Campaign,
        [Parameter(ParameterSetName = 'List')]
        [Nullable[bool]]
        #Only returns published ($true) or unpublished ($false) emails
        $IsPublished,
        [Parameter(ParameterSetName = 'List')]
        [datetime]
        #Only returns emails created after this time
        $CreatedAfter,
        [Parameter(ParameterSetName = 'List')]
        [datetime]
        #Only returns emails updated after this time
        $UpdatedAfter,
        [Parameter(ParameterSetName = 'List')]
        [string[]]
        #Sorts by these properties, prefix with - for descending, e.g -updatedAt
        $Sort,
        [Parameter()]
        [string[]]
        #Only returns these properties of each email
        $Properties,
        [Parameter()]
        [switch]
        #Includes the emails' send statistics
        $IncludeStats,
        [Parameter()]
        [switch]
        #Returns archived emails
        $Archived,
        [Parameter(ParameterSetName = 'List')]
        [int]
        #The maximum number of emails to return
        $Limit = 0
    )

    process {
        $Query = @{ includedProperties = $Properties }
        if($IncludeStats){ $Query.includeStats = 'true' }
        if($Archived){ $Query.archived = 'true' }
        if($EmailId){
            $Uri = "marketing/emails/2026-09/$EmailId"
            if($Draft){ return Invoke-HubSpotRestMethod -Uri "$Uri/draft" }
            if($Variation){ $Uri += '/ab-test/get-variation' }
            return Invoke-HubSpotRestMethod -Uri $Uri -Query $Query
        }
        $Query += @{ limit = 100; type = $Type; campaign = $Campaign; sort = $Sort }
        if($null -ne $IsPublished){ $Query.isPublished = "$IsPublished".ToLower() }
        if($CreatedAfter){ $Query.createdAfter = $CreatedAfter.ToUniversalTime().ToString('o') }
        if($UpdatedAfter){ $Query.updatedAfter = $UpdatedAfter.ToUniversalTime().ToString('o') }
        Invoke-HubSpotRestMethod -Uri 'marketing/emails/2026-09' -Query $Query -Paginate -Limit $Limit
    }
}
