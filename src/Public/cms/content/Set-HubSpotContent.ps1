function Set-HubSpotContent {
    <#
    .SYNOPSIS
        Updates website pages, landing pages, blog posts, authors, tags or folders
    .DESCRIPTION
        Changes the given properties of CMS content. -Draft changes only a page's or post's draft, to publish later with Publish-HubSpotContent.
        Several items can be piped in with -InputObject (each with id), they are updated in one batch call.
    .OUTPUTS
        PSCustomObject. The content.
    .EXAMPLE
        Set-HubSpotContent -Type SitePage -Id 537538297079 -Properties @{ htmlTitle = 'Pricing | Example' } -Draft
    .EXAMPLE
        Get-HubSpotContent -Type BlogPost -Filter @{ state = 'PUBLISHED' } | ForEach-Object { @{ id = $_.id; archivedInDashboard = $true } } | Set-HubSpotContent -Type BlogPost
    .LINK
        https://developers.hubspot.com/docs/api-reference/latest/cms/pages/guide
    #>
    [CmdletBinding(SupportsShouldProcess, DefaultParameterSetName = 'Single')]
    param (
        [Parameter(Mandatory, Position = 0)]
        [ValidateSet('SitePage', 'LandingPage', 'LandingPageFolder', 'BlogPost', 'BlogAuthor', 'BlogTag')]
        [string]
        #The content type
        $Type,
        [Parameter(Mandatory, Position = 1, ParameterSetName = 'Single')]
        [string]
        #The item's ID
        $Id,
        [Parameter(Mandatory, Position = 2, ParameterSetName = 'Single')]
        [hashtable]
        #The properties to change
        $Properties,
        [Parameter(ParameterSetName = 'Single')]
        [switch]
        #Changes only the draft of a page or post
        $Draft,
        [Parameter(Mandatory, ParameterSetName = 'Batch', ValueFromPipeline)]
        [hashtable[]]
        #Several items' changes, each with id
        $InputObject
    )

    begin {
        $Items = [System.Collections.Generic.List[hashtable]]::new()
    }

    process {
        if($InputObject){
            $InputObject | ForEach-Object { $Items.Add($_) }
        }else{
            $Item = $Properties.Clone()
            $Item.id = $Id
            $Items.Add($Item)
        }
    }

    end {
        if(-not $Items.Count -or -not $PSCmdlet.ShouldProcess("$($Items.Count) $Type items", "Update$(if($Draft){ ' draft' })")){ return }
        $Uri = $Script:HubSpotContentUri[$Type]
        if($Items.Count -eq 1){
            $Item = $Items[0].Clone()
            $ItemId = $Item.id; $Item.Remove('id')
            Invoke-HubSpotRestMethod -Uri "$Uri/$ItemId$(if($Draft){ '/draft' })" -Method Patch -Body $Item
        }else{
            (Invoke-HubSpotRestMethod -Uri "$Uri/batch/update" -Method Post -Body @{ inputs = $Items.ToArray() }).results
        }
    }
}
