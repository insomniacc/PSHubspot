function Remove-HubSpotContent {
    <#
    .SYNOPSIS
        Deletes website pages, landing pages, blog posts, authors, tags or folders
    .DESCRIPTION
        Deletes CMS content; several items are deleted in one batch call. Deleted content is returned by Get-HubSpotContent -Archived.
        This isn't the dashboard's archive: for that, set archivedInDashboard to $true with Set-HubSpotContent.
    .OUTPUTS
        None.
    .EXAMPLE
        Get-HubSpotContent -Type LandingPage -Filter @{ name__icontains = 'test' } | Remove-HubSpotContent -Type LandingPage
    .LINK
        https://developers.hubspot.com/docs/api-reference/latest/cms/pages/guide
    #>
    [CmdletBinding(SupportsShouldProcess, ConfirmImpact = 'High')]
    param (
        [Parameter(Mandatory, Position = 0)]
        [ValidateSet('SitePage', 'LandingPage', 'LandingPageFolder', 'BlogPost', 'BlogAuthor', 'BlogTag')]
        [string]
        #The content type
        $Type,
        [Parameter(Mandatory, Position = 1, ValueFromPipelineByPropertyName)]
        [string[]]
        #The items' IDs
        $Id
    )

    begin {
        $Ids = [System.Collections.Generic.List[string]]::new()
    }

    process {
        $Id | ForEach-Object { $Ids.Add($_) }
    }

    end {
        if(-not $Ids.Count -or -not $PSCmdlet.ShouldProcess("$($Ids.Count) $Type items", 'Delete')){ return }
        $Uri = $Script:HubSpotContentUri[$Type]
        if($Ids.Count -eq 1){
            Invoke-HubSpotRestMethod -Uri "$Uri/$($Ids[0])" -Method Delete
        }else{
            #? CMS batch archive returns the archived items; failures are already written as errors
            $null = Invoke-HubSpotRestMethod -Uri "$Uri/batch/archive" -Method Post -Body @{ inputs = $Ids.ToArray() }
        }
    }
}
