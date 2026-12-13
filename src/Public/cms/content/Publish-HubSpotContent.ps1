function Publish-HubSpotContent {
    <#
    .SYNOPSIS
        Publishes a page's or blog post's draft
    .DESCRIPTION
        Pushes the draft of a live website page, landing page or blog post live, or with -PublishDate schedules it to be published then.
        Content that has never been published only goes live through scheduling: use -PublishDate, e.g (Get-Date).AddSeconds(5).
        A blog post needs a metaDescription and a featuredImage to be scheduled; it also goes live by setting its state, e.g Set-HubSpotContent -Type BlogPost -Id 123 -Properties @{ metaDescription = 'Summary'; state = 'PUBLISHED' }.
    .OUTPUTS
        None.
    .EXAMPLE
        Publish-HubSpotContent -Type SitePage -Id 537538297079
    .EXAMPLE
        Publish-HubSpotContent -Type SitePage -Id 537538297079 -PublishDate (Get-Date).AddSeconds(5)
    .EXAMPLE
        Publish-HubSpotContent -Type BlogPost -Id 123456 -PublishDate (Get-Date '2027-01-05 09:00')
    .LINK
        https://developers.hubspot.com/docs/api-reference/latest/cms/pages/guide
    #>
    [CmdletBinding(SupportsShouldProcess)]
    param (
        [Parameter(Mandatory, Position = 0)]
        [ValidateSet('SitePage', 'LandingPage', 'BlogPost')]
        [string]
        #The content type
        $Type,
        [Parameter(Mandatory, Position = 1, ValueFromPipelineByPropertyName)]
        [string]
        #The page's or post's ID
        $Id,
        [datetime]
        #When to publish, instead of pushing the draft live now
        $PublishDate
    )

    process {
        $Uri = $Script:HubSpotContentUri[$Type]
        if($PublishDate){
            if($PSCmdlet.ShouldProcess("$Type $Id", "Schedule for $PublishDate")){
                Invoke-HubSpotRestMethod -Uri "$Uri/schedule" -Method Post -Body @{ id = $Id; publishDate = $PublishDate.ToUniversalTime().ToString('o') }
            }
        }elseif($PSCmdlet.ShouldProcess("$Type $Id", 'Publish draft')){
            Invoke-HubSpotRestMethod -Uri "$Uri/$Id/draft/push-live" -Method Post
        }
    }
}
