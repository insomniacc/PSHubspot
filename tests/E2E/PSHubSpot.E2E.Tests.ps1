<#
    End-to-end tests against a live HubSpot account, run with ./Build.ps1 -EndToEnd. Use a developer test account: records are created and deleted.
    Environment variables:
      PSHUBSPOT_E2E_ACCESSTOKEN  A private app access token or service key with CRM object scopes (required)
      PSHUBSPOT_E2E_ENTERPRISE   Set to run the tests that need Enterprise features (campaigns, custom objects, extra pipelines, HubDB), e.g on a developer test account with Enterprise trials
      PSHUBSPOT_E2E_DEVELOPERAPIKEY and PSHUBSPOT_E2E_APPID  Set both to run the tests of an app's settings (media bridge, webhooks) with the developer API key
      PSHUBSPOT_E2E_CLIENTID, PSHUBSPOT_E2E_CLIENTSECRET and PSHUBSPOT_E2E_REFRESHTOKEN  Set all three to run the OAuth and webhooks journal tests, with an OAuth app installed in the account
    A test account whose trials have expired behaves as a free account: the Enterprise tests then fail, so run them on an account with active trials.
#>
BeforeDiscovery {
    $Skip = -not $env:PSHUBSPOT_E2E_ACCESSTOKEN
    $SkipEnterprise = -not $env:PSHUBSPOT_E2E_ENTERPRISE
    $SkipApp = -not ($env:PSHUBSPOT_E2E_DEVELOPERAPIKEY -and $env:PSHUBSPOT_E2E_APPID)
    $SkipOAuth = -not ($env:PSHUBSPOT_E2E_CLIENTID -and $env:PSHUBSPOT_E2E_CLIENTSECRET -and $env:PSHUBSPOT_E2E_REFRESHTOKEN)
}

Describe 'PSHubSpot end-to-end' -Tag 'E2E' -Skip:$Skip {
    BeforeAll {
        Import-Module (Join-Path ($PSScriptRoot | Split-Path -Parent | Split-Path -Parent) 'src/PSHubSpot.psd1') -Force -ErrorAction Stop
        Set-HubSpotAuth -AccessToken (ConvertTo-SecureString $env:PSHUBSPOT_E2E_ACCESSTOKEN -AsPlainText -Force)
        $Stamp = [guid]::NewGuid().ToString('N').Substring(0, 8)
        $Email = "pshubspot-e2e-$Stamp@example.com"
        #? Non-ASCII, to check the body is sent as UTF-8 on Windows PowerShell 5.1
        $FirstName = 'Zo' + [char]0xEB
        $Created = [System.Collections.Generic.List[string]]::new()
        $CreatedCompanies = [System.Collections.Generic.List[string]]::new()
    }

    AfterAll {
        foreach($Id in $Created){ Remove-HubSpotContact -Id $Id -Confirm:$false -ErrorAction SilentlyContinue }
        foreach($Id in $CreatedCompanies){ Remove-HubSpotCompany -Id $Id -Confirm:$false -ErrorAction SilentlyContinue }
        Get-HubSpotAssociationLabel -ObjectType contacts -ToObjectType companies | Where-Object label -like "PSHubSpot E2E $Stamp*" |
            Remove-HubSpotAssociationLabel -ObjectType contacts -ToObjectType companies -Confirm:$false -ErrorAction SilentlyContinue
    }

    Context 'Associations' {
        BeforeAll {
            $Script:AssocContact = New-HubSpotContact -Properties @{ email = "pshubspot-e2e-$Stamp-assoc@example.com" }
            $Script:LoneContact = New-HubSpotContact -Properties @{ email = "pshubspot-e2e-$Stamp-lone@example.com" }
            $Created.Add($AssocContact.id); $Created.Add($LoneContact.id)
            $Script:AssocCompanies = 1, 2 | ForEach-Object { New-HubSpotCompany -Properties @{ name = "PSHubSpot E2E $Stamp $_" } }
            $AssocCompanies.id | ForEach-Object { $CreatedCompanies.Add($_) }
        }

        It 'Creates default and primary associations and lists them' {
            New-HubSpotAssociation -ObjectType contacts -Id $AssocContact.id -ToObjectType companies -ToId $AssocCompanies[0].id | Out-Null
            New-HubSpotAssociation -ObjectType contacts -Id $AssocContact.id -ToObjectType companies -ToId $AssocCompanies[1].id -AssociationTypeId 1 | Out-Null
            $Associations = Get-HubSpotAssociation -ObjectType contacts -Id $AssocContact.id -ToObjectType companies
            $Associations.id | Sort-Object | Should -Be ($AssocCompanies.id | Sort-Object)
            ($Associations | Where-Object id -eq $AssocCompanies[1].id).associationTypes.label | Should -Contain 'Primary'
        }

        It 'Reads associations in a batch, without errors for records that have none' {
            $Result = $AssocContact, $LoneContact | Invoke-HubSpotAssociationBatch -ObjectType contacts -ToObjectType companies -Action Read -ErrorVariable Failures
            @($Result).Count | Should -Be 1
            $Failures | Should -BeNullOrEmpty
        }

        It 'Creates, renames and deletes a custom label' {
            $Label = New-HubSpotAssociationLabel -ObjectType contacts -ToObjectType companies -Name "pshubspot_e2e_$Stamp" -Label "PSHubSpot E2E $Stamp" -Confirm:$false
            $TypeId = ($Label | Where-Object fromObjectTypeId -eq '0-1').typeId
            Set-HubSpotAssociationLabel -ObjectType contacts -ToObjectType companies -AssociationTypeId $TypeId -Name "pshubspot_e2e_$Stamp" -Label "PSHubSpot E2E $Stamp renamed" -Confirm:$false
            (Get-HubSpotAssociationLabel -ObjectType contacts -ToObjectType companies | Where-Object typeId -eq $TypeId).label | Should -Be "PSHubSpot E2E $Stamp renamed"
            Remove-HubSpotAssociationLabel -ObjectType contacts -ToObjectType companies -AssociationTypeId $TypeId -Confirm:$false
            Get-HubSpotAssociationLabel -ObjectType contacts -ToObjectType companies | Where-Object typeId -eq $TypeId | Should -BeNullOrEmpty
        }

        It 'Removes the associations' {
            $AssocCompanies | ForEach-Object { Remove-HubSpotAssociation -ObjectType contacts -Id $AssocContact.id -ToObjectType companies -ToId $_.id -Confirm:$false }
            Get-HubSpotAssociation -ObjectType contacts -Id $AssocContact.id -ToObjectType companies | Should -BeNullOrEmpty
        }
    }

    Context 'Contact lifecycle' {
        It 'Creates a contact' {
            $Script:Contact = New-HubSpotContact -Properties @{ email = $Email; firstname = $FirstName }
            $Created.Add($Contact.id)
            $Contact.properties.firstname | Should -Be $FirstName
        }

        It 'Gets it by email' {
            (Get-HubSpotContact -Id $Email -IdProperty email -Properties firstname).properties.firstname | Should -Be $FirstName
        }

        It 'Updates it through the pipeline' {
            (Get-HubSpotContact -Id $Contact.id | Set-HubSpotContact -Properties @{ jobtitle = 'Tester' }).properties.jobtitle | Should -Be 'Tester'
        }

        It 'Lists contacts up to -Limit across pages' {
            @(Invoke-HubSpotRestMethod -Uri 'crm/objects/2026-09/contacts' -Query @{ limit = 1 } -Paginate -Limit 2).Count | Should -Be 2
        }

        It 'Returns HubSpot''s validation message' {
            { Set-HubSpotContact -Id $Contact.id -Properties @{ pshubspot_missing_property = 1 } -ErrorAction Stop } | Should -Throw '*PROPERTY_DOESNT_EXIST*'
        }

        It 'Archives it' {
            Remove-HubSpotContact -Id $Contact.id -Confirm:$false
            (Get-HubSpotContact -Id $Contact.id -Archived).archived | Should -BeTrue
        }
    }

    Context 'Batches, search and merge' {
        It 'Creates, reads, searches and merges in batches' {
            $Batch = Invoke-HubSpotObjectBatch -ObjectType contacts -Action Create -Inputs @(1, 2 | ForEach-Object { @{ properties = @{ email = "pshubspot-e2e-$Stamp-$_@example.com" } } })
            $Batch.id | ForEach-Object { $Created.Add($_) }
            @($Batch).Count | Should -Be 2

            ($Batch | Invoke-HubSpotObjectBatch -ObjectType contacts -Action Read -Properties email).properties.email | Sort-Object | Should -Be ($Batch.properties.email | Sort-Object)

            #? Search is eventually consistent, new records can take a few seconds to be found
            $Found = $null
            foreach($Attempt in 1..10){
                $Found = Search-HubSpotContact -Filter @{ propertyName = 'email'; operator = 'EQ'; value = $Batch[0].properties.email }
                if($Found){ break }
                Start-Sleep -Seconds 3
            }
            $Found.id | Should -Be $Batch[0].id

            $Merged = Merge-HubSpotObject -ObjectType contacts -PrimaryId $Batch[0].id -MergeId $Batch[1].id -Confirm:$false
            $Created.Add($Merged.id)
            $Merged.id | Should -Not -BeNullOrEmpty
        }
    }

    Context 'Properties' {
        AfterAll {
            Get-HubSpotProperty -ObjectType contacts | Where-Object name -like "pshubspot_e2e_$Stamp*" | Remove-HubSpotProperty -ObjectType contacts -Confirm:$false -ErrorAction SilentlyContinue
            Remove-HubSpotPropertyGroup -ObjectType contacts -Name "pshubspot_e2e_$Stamp" -Confirm:$false -ErrorAction SilentlyContinue
        }

        It 'Creates, updates and archives a property in its own group' {
            New-HubSpotPropertyGroup -ObjectType contacts -Name "pshubspot_e2e_$Stamp" -Label "PSHubSpot E2E $Stamp" | Out-Null
            $Property = New-HubSpotProperty -ObjectType contacts -Name "pshubspot_e2e_$Stamp" -Label 'E2E' -Type enumeration -FieldType select -GroupName "pshubspot_e2e_$Stamp" -Options @{ label = 'Red'; value = 'red' }
            $Updated = Set-HubSpotProperty -ObjectType contacts -Name $Property.name -Options @{ label = 'Red'; value = 'red' }, @{ label = 'Green'; value = 'green' }
            $Updated.options.value | Sort-Object | Should -Be 'green', 'red'
            (Get-HubSpotProperty -ObjectType contacts -Name $Property.name).groupName | Should -Be "pshubspot_e2e_$Stamp"
            $Property | Remove-HubSpotProperty -ObjectType contacts -Confirm:$false
            (Get-HubSpotProperty -ObjectType contacts -Name $Property.name -Archived).archived | Should -BeTrue
        }
    }

    Context 'Lists' {
        It 'Creates a manual list, adds and removes members, then deletes it' {
            $Members = 1, 2 | ForEach-Object { New-HubSpotContact -Properties @{ email = "pshubspot-e2e-$Stamp-list$_@example.com" } }
            $Members.id | ForEach-Object { $Created.Add($_) }
            $List = New-HubSpotList -Name "PSHubSpot E2E $Stamp" -ObjectTypeId 0-1 -ProcessingType MANUAL
            try {
                ($Members | Add-HubSpotListMember -ListId $List.listId).recordsIdsAdded | Sort-Object | Should -Be ($Members.id | Sort-Object)
                (Get-HubSpotListMember -ListId $List.listId).id | Sort-Object | Should -Be ($Members.id | Sort-Object)
                (Get-HubSpotListMembership -ObjectTypeId 0-1 -RecordId $Members[0].id).recordListMemberships.listId | Should -Contain $List.listId
                $Members[0] | Remove-HubSpotListMember -ListId $List.listId -Confirm:$false | Out-Null
                (Get-HubSpotListMember -ListId $List.listId).id | Should -Be $Members[1].id
                (Set-HubSpotList -ListId $List.listId -Name "PSHubSpot E2E $Stamp renamed").name | Should -Be "PSHubSpot E2E $Stamp renamed"
            } finally {
                Remove-HubSpotList -ListId $List.listId -Confirm:$false
            }
        }
    }

    Context 'Imports and exports' {
        It 'Imports a CSV file' {
            $Csv = Join-Path $TestDrive 'import.csv'
            [System.IO.File]::WriteAllText($Csv, "Email,First Name`npshubspot-e2e-$Stamp-import@example.com,$FirstName")
            $Import = New-HubSpotImport -Path $Csv -ObjectTypeId 0-1 -ColumnMapping @{ 'Email' = 'email'; 'First Name' = 'firstname' } -Name "PSHubSpot E2E $Stamp"
            foreach($Attempt in 1..20){
                $Import = Get-HubSpotImport -ImportId $Import.id
                if($Import.state -notin 'STARTED', 'PROCESSING', 'DEFERRED'){ break }
                Start-Sleep -Seconds 3
            }
            $Import.state | Should -Be 'DONE'
            $Contact = Get-HubSpotContact -Id "pshubspot-e2e-$Stamp-import@example.com" -IdProperty email -Properties firstname
            $Created.Add($Contact.id)
            $Contact.properties.firstname | Should -Be $FirstName
        }

        It 'Exports records' {
            $Export = Start-HubSpotExport -ObjectType contacts -Properties email -Filter @{ propertyName = 'email'; operator = 'EQ'; value = "pshubspot-e2e-$Stamp-import@example.com" }
            foreach($Attempt in 1..20){
                $Status = Get-HubSpotExport -ExportId $Export.id -Status
                if($Status.status -in 'COMPLETE', 'CANCELED'){ break }
                Start-Sleep -Seconds 3
            }
            $Status.status | Should -Be 'COMPLETE'
            $Status.result | Should -Match '^https://'
        }
    }

    Context 'Limits and task series' {
        It 'Reads record limits' {
            (Get-HubSpotLimit Records).hubspotDefinedObjectTypes.objectTypeId | Should -Contain '0-1'
        }

        It 'Makes a task repeat, changes and stops the series' {
            $Task = New-HubSpotTask -Properties @{ hs_task_subject = "PSHubSpot E2E $Stamp"; hs_timestamp = (Get-Date).AddDays(1).ToString('o') }
            try {
                (New-HubSpotTaskSeries -TaskId $Task.id -RepeatInterval 'FREQ=WEEKLY;BYDAY=MO').series.repeatInterval | Should -Be 'FREQ=WEEKLY;BYDAY=MO'
                (Set-HubSpotTaskSeries -TaskId $Task.id -RepeatInterval 'FREQ=DAILY').series.repeatInterval | Should -Be 'FREQ=DAILY'
                Remove-HubSpotTaskSeries -TaskId $Task.id -Confirm:$false
                (Get-HubSpotTaskSeries -TaskId $Task.id).series.repeatStatus | Should -Be 'STOPPED_BY_USER'
            } finally {
                Remove-HubSpotTask -Id $Task.id -Confirm:$false
            }
        }
    }

    Context 'Pipelines and owners' {
        It 'Adds, updates and deletes a deal stage' {
            $Stage = New-HubSpotPipelineStage -ObjectType deals -PipelineId default -Label "PSHubSpot E2E $Stamp" -DisplayOrder 99 -Metadata @{ probability = '0.5' }
            try {
                (Set-HubSpotPipelineStage -ObjectType deals -PipelineId default -StageId $Stage.id -Metadata @{ probability = '0.6' }).metadata.probability | Should -Be '0.6'
            } finally {
                Remove-HubSpotPipelineStage -ObjectType deals -PipelineId default -StageId $Stage.id -Confirm:$false
            }
            Get-HubSpotPipelineStage -ObjectType deals -PipelineId default | Where-Object id -eq $Stage.id | Should -BeNullOrEmpty
        }

        It 'Gets owners by owner ID and user ID' {
            $Owner = Get-HubSpotOwner -Limit 1
            (Get-HubSpotOwner -Id $Owner.userId -IdProperty userId).id | Should -Be $Owner.id
        }
    }

    Context 'Marketing emails' {
        It 'Creates, drafts, restores, clones and deletes an email' {
            $Mail = New-HubSpotMarketingEmail -Name "PSHubSpot E2E $Stamp" -Subject 'First'
            $Clone = $null
            try {
                (Set-HubSpotMarketingEmail -EmailId $Mail.id -Subject 'Second').subject | Should -Be 'Second'
                (Set-HubSpotMarketingEmail -EmailId $Mail.id -Draft -Name "PSHubSpot E2E $Stamp draft").name | Should -Be "PSHubSpot E2E $Stamp draft"
                Reset-HubSpotMarketingEmailDraft -EmailId $Mail.id -Confirm:$false
                (Get-HubSpotMarketingEmail -EmailId $Mail.id -Draft).name | Should -Be "PSHubSpot E2E $Stamp"
                $First = Get-HubSpotMarketingEmailRevision -EmailId $Mail.id | Select-Object -Last 1
                Restore-HubSpotMarketingEmailRevision -EmailId $Mail.id -RevisionId $First.id -Confirm:$false
                (Get-HubSpotMarketingEmail -EmailId $Mail.id).subject | Should -Be 'First'
                $Clone = Copy-HubSpotMarketingEmail -EmailId $Mail.id -Name "PSHubSpot E2E $Stamp clone"
                $Clone.subject | Should -Be 'First'
            } finally {
                $Mail, $Clone | Where-Object { $_ } | Remove-HubSpotMarketingEmail -Confirm:$false
            }
        }
    }

    Context 'Marketing events' {
        It 'Creates an event, records a registration, completes and deletes it' {
            $MarketingEvent = New-HubSpotMarketingEvent -ExternalAccountId 'pshubspot-e2e' -ExternalEventId $Stamp -Name "PSHubSpot E2E $Stamp" -Organizer 'PSHubSpot' -Start (Get-Date).AddDays(-1) -End (Get-Date).AddDays(-1).AddHours(1)
            try {
                (Set-HubSpotMarketingEvent -MarketingEventId $MarketingEvent.objectId -Description 'Updated').eventDescription | Should -Be 'Updated'
                $Contact = New-HubSpotContact -Properties @{ email = "pshubspot-e2e-$Stamp-event@example.com" }
                $Created.Add($Contact.id)
                ($Contact | Add-HubSpotMarketingEventParticipant -MarketingEventId $MarketingEvent.objectId -State register).vid | Should -Be $Contact.id
                (Complete-HubSpotMarketingEvent -ExternalEventId $Stamp -ExternalAccountId 'pshubspot-e2e' -Start (Get-Date).AddDays(-1) -End (Get-Date).AddDays(-1).AddHours(1)).eventCompleted | Should -BeTrue
            } finally {
                Remove-HubSpotMarketingEvent -ExternalEventId $Stamp -ExternalAccountId 'pshubspot-e2e' -Confirm:$false
            }
            Get-HubSpotMarketingEvent | Where-Object objectId -eq $MarketingEvent.objectId | Should -BeNullOrEmpty
        }
    }

    Context 'CMS' {
        It 'Creates, updates and deletes a URL redirect' {
            $Redirect = New-HubSpotUrlRedirect -RoutePrefix "/pshubspot-e2e-$Stamp" -Destination '/'
            try {
                ($Redirect | Set-HubSpotUrlRedirect -RedirectStyle 302).redirectStyle | Should -Be 302
                (Get-HubSpotUrlMapping -MappingId $Redirect.id).routePrefix | Should -Be "/pshubspot-e2e-$Stamp"
            } finally {
                $Redirect | Remove-HubSpotUrlRedirect -Confirm:$false
            }
        }

        It 'Creates a page, edits and publishes its draft, then deletes it' {
            $Page = New-HubSpotContent -Type SitePage -Properties @{ name = "PSHubSpot E2E $Stamp"; slug = "pshubspot-e2e-$Stamp" }
            try {
                Set-HubSpotContent -Type SitePage -Id $Page.id -Properties @{ htmlTitle = 'E2E' } -Draft | Out-Null
                (Get-HubSpotContent -Type SitePage -Id $Page.id).htmlTitle | Should -BeNullOrEmpty
                Publish-HubSpotContent -Type SitePage -Id $Page.id -Confirm:$false
                (Get-HubSpotContent -Type SitePage -Id $Page.id).htmlTitle | Should -Be 'E2E'
            } finally {
                Remove-HubSpotContent -Type SitePage -Id $Page.id -Confirm:$false
            }
        }

        It 'Publishes, edits, schedules and deletes a tagged blog post' {
            $Blog = Get-HubSpotContent -Type Blog | Select-Object -First 1
            if(-not $Blog){ Set-ItResult -Skipped -Because 'the account has no blog (blogs can only be created in HubSpot)' ; return }
            $Tag = New-HubSpotContent -Type BlogTag -Properties @{ name = "pshubspot-e2e-$Stamp" }
            $Author = New-HubSpotContent -Type BlogAuthor -Properties @{ fullName = "PSHubSpot E2E $Stamp"; email = "pshubspot-e2e-$Stamp@example.com" }
            $Posts = [System.Collections.Generic.List[string]]::new()
            try {
                $Post = New-HubSpotContent -Type BlogPost -Properties @{ contentGroupId = $Blog.id; name = "PSHubSpot E2E $Stamp"; slug = "pshubspot-e2e-$Stamp"; blogAuthorId = $Author.id; tagIds = @($Tag.id); postBody = '<p>E2E</p>'; metaDescription = 'E2E' }
                $Posts.Add($Post.id)
                (Set-HubSpotContent -Type BlogPost -Id $Post.id -Properties @{ state = 'PUBLISHED' }).currentlyPublished | Should -BeTrue
                Set-HubSpotContent -Type BlogPost -Id $Post.id -Properties @{ htmlTitle = 'E2E' } -Draft | Out-Null
                Publish-HubSpotContent -Type BlogPost -Id $Post.id -Confirm:$false
                (Get-HubSpotContent -Type BlogPost -Id $Post.id).htmlTitle | Should -Be 'E2E'
                (Get-HubSpotContent -Type BlogPost -Filter @{ tagId = $Tag.id }).id | Should -Be $Post.id
                $Copy = Copy-HubSpotContent -Type BlogPost -Id $Post.id -Name "PSHubSpot E2E $Stamp copy"
                $Posts.Add($Copy.id)
                Set-HubSpotContent -Type BlogPost -Id $Copy.id -Properties @{ featuredImage = 'https://example.com/e2e.png'; useFeaturedImage = $true } | Out-Null
                Publish-HubSpotContent -Type BlogPost -Id $Copy.id -PublishDate (Get-Date).AddDays(7) -Confirm:$false
                (Get-HubSpotContent -Type BlogPost -Id $Copy.id).state | Should -Be 'SCHEDULED'
                (New-HubSpotContentTranslation -Type BlogTag -Id $Tag.id -Language de -PrimaryLanguage en -Properties @{ name = "pshubspot-e2e-$Stamp-de" }).translatedFromId | Should -Be $Tag.id
            } finally {
                if($Posts.Count){ Remove-HubSpotContent -Type BlogPost -Id $Posts -Confirm:$false }
                Get-HubSpotContent -Type BlogTag | Where-Object name -like "pshubspot-e2e-$Stamp*" | Remove-HubSpotContent -Type BlogTag -Confirm:$false
                Remove-HubSpotContent -Type BlogAuthor -Id $Author.id -Confirm:$false
            }
        }

        It 'Publishes a page from an uploaded template and finds it with site search' {
            $Word = "pshubspot$Stamp"
            $Template = Join-Path ([System.IO.Path]::GetTempPath()) "pshubspot-e2e-$Stamp.html"
            Set-Content $Template "<!--`n  templateType: page`n  isAvailableForNewContent: true`n-->`n<!doctype html><html><head><title>{{ content.html_title }}</title>{{ standard_header_includes }}</head><body><p>$Word</p>{{ standard_footer_includes }}</body></html>"
            Set-HubSpotSourceCode -Path "pshubspot-e2e-$Stamp/page.html" -File $Template | Out-Null
            $Page = New-HubSpotContent -Type SitePage -Properties @{ name = "PSHubSpot E2E $Stamp"; slug = "pshubspot-e2e-search-$Stamp"; htmlTitle = "PSHubSpot E2E $Word"; templatePath = "pshubspot-e2e-$Stamp/page.html" }
            try {
                #? A page that was never published goes live through scheduling, push-live only publishes the draft of a live page
                Publish-HubSpotContent -Type SitePage -Id $Page.id -PublishDate (Get-Date).AddSeconds(5)
                #? Pages reach the index in about a minute, but search results only after about five (December 2026)
                $Indexed = $null
                foreach($Try in 1..18){
                    Start-Sleep -Seconds 10
                    $Indexed = Get-HubSpotSiteSearchIndex -ContentId $Page.id -Type SITE_PAGE -ErrorAction SilentlyContinue
                    if($Indexed){ break }
                }
                $Indexed.fields.path_filter.value | Should -Be "/pshubspot-e2e-search-$Stamp"
                { Search-HubSpotSite -Query $Word -Type SITE_PAGE -ErrorAction Stop } | Should -Not -Throw
            } finally {
                Remove-HubSpotContent -Type SitePage -Id $Page.id -Confirm:$false
                Remove-HubSpotSourceCode -Path "pshubspot-e2e-$Stamp" -Confirm:$false
                Remove-Item $Template -ErrorAction SilentlyContinue
            }
        }
    }

    Context 'Subscriptions' {
        It 'Subscribes a contact, then unsubscribes it from all email' {
            $SubscriberEmail = "pshubspot-e2e-$Stamp-subs@example.com"
            $Created.Add((New-HubSpotContact -Properties @{ email = $SubscriberEmail }).id)
            $Type = Get-HubSpotSubscriptionType | Where-Object { $_.isActive -and -not $_.isInternal } | Select-Object -First 1
            (Set-HubSpotSubscriptionStatus $SubscriberEmail -SubscriptionId $Type.id -Status Subscribed -LegalBasis CONSENT_WITH_NOTICE -LegalBasisExplanation 'E2E').status | Should -Be 'SUBSCRIBED'
            (Get-HubSpotSubscriptionStatus $SubscriberEmail | Where-Object subscriptionId -eq $Type.id).status | Should -Be 'SUBSCRIBED'
            Set-HubSpotSubscriptionStatus $SubscriberEmail -UnsubscribeFromAll -Confirm:$false | Should -Not -BeNullOrEmpty
            (Get-HubSpotSubscriptionStatus $SubscriberEmail -UnsubscribedFromAll).status | Should -Be 'UNSUBSCRIBED'
        }
    }

    Context 'Files' {
        It 'Uploads, renames, downloads and deletes a file in a new folder' {
            $Folder = New-HubSpotFileFolder -Name "PSHubSpot E2E $Stamp"
            try {
                $LocalFile = Join-Path ([System.IO.Path]::GetTempPath()) "pshubspot-e2e-$Stamp.txt"
                Set-Content $LocalFile "PSHubSpot $FirstName" -Encoding utf8
                $File = New-HubSpotFile -File (Get-Item $LocalFile) -FolderId $Folder.id
                $File.access | Should -Be 'PRIVATE'
                (Set-HubSpotFile -Id $File.id -Name 'renamed').path | Should -Be "/PSHubSpot E2E $Stamp/renamed.txt"
                (Get-HubSpotFile -Path "/PSHubSpot E2E $Stamp/renamed.txt").id | Should -Be $File.id
                Save-HubSpotFile -Id $File.id -OutFile "$LocalFile.download"
                Get-Content "$LocalFile.download" -Raw -Encoding utf8 | Should -Be (Get-Content $LocalFile -Raw -Encoding utf8)
                Remove-HubSpotFile -Id $File.id -Confirm:$false
            } finally {
                Remove-HubSpotFileFolder -Id $Folder.id -Confirm:$false
                Remove-Item $LocalFile, "$LocalFile.download" -ErrorAction SilentlyContinue
            }
        }
    }

    Context 'Conversations' {
        It 'Reads inboxes, their channel accounts and a user''s actor, and creates a visitor token' {
            $Inbox = Get-HubSpotConversationInbox | Select-Object -First 1
            (Get-HubSpotConversationInbox -Id $Inbox.id).name | Should -Be $Inbox.name
            Get-HubSpotConversationChannelAccount -InboxId $Inbox.id | ForEach-Object { $_.inboxId | Should -Be $Inbox.id }
            $User = Get-HubSpotUser | Select-Object -First 1
            (Get-HubSpotConversationActor -Id "A-$($User.id)").type | Should -Be 'AGENT'
            (New-HubSpotVisitorToken -Email $Email).token | Should -Not -BeNullOrEmpty
        }

        It 'Comments on a thread, closes, archives, restores and reopens it' {
            $Thread = Get-HubSpotConversationThread -Status OPEN -Limit 1
            if(-not $Thread){ Set-ItResult -Skipped -Because 'the account has no open threads (email the inbox address to make one)'; return }
            $Incoming = Get-HubSpotConversationMessage -ThreadId $Thread.id | Where-Object direction -eq INCOMING | Select-Object -Last 1
            (Get-HubSpotConversationMessage -ThreadId $Thread.id -Id $Incoming.id -OriginalContent).text | Should -Not -BeNullOrEmpty
            (Send-HubSpotConversationMessage -ThreadId $Thread.id -Text "PSHubSpot E2E $Stamp" -Comment).type | Should -Be 'COMMENT'
            (Set-HubSpotConversationThread -Id $Thread.id -Status CLOSED).status | Should -Be 'CLOSED'
            try {
                Remove-HubSpotConversationThread -Id $Thread.id -Confirm:$false
                (Get-HubSpotConversationThread -Archived).id | Should -Contain $Thread.id
            } finally {
                Set-HubSpotConversationThread -Id $Thread.id -Restore | Out-Null
                Set-HubSpotConversationThread -Id $Thread.id -Status OPEN | Out-Null
            }
            (Get-HubSpotConversationThread -Id $Thread.id).status | Should -Be 'OPEN'
        }
    }

    Context 'Scheduler' {
        It 'Lists meeting links, and finds no link for an unknown slug' {
            { Get-HubSpotMeetingLink -Limit 5 } | Should -Not -Throw
            { Get-HubSpotMeetingLink -Slug "pshubspot-e2e-$Stamp" -TimeZone Europe/London -ErrorAction Stop } | Should -Throw '*slug does not exist*'
        }

        It 'Reads a meeting link''s booking info and free times' {
            $Link = Get-HubSpotMeetingLink -Limit 1
            if(-not $Link){ Set-ItResult -Skipped -Because 'the account has no meeting links'; return }
            (Get-HubSpotMeetingLink -Slug $Link.slug -TimeZone Europe/London).linkId | Should -Be $Link.id
            (Get-HubSpotMeetingLinkAvailability -Slug $Link.slug -TimeZone Europe/London).linkAvailability | Should -Not -BeNullOrEmpty
        }
    }

    Context 'IP ranges' {
        It 'Lists HubSpot''s IP ranges in both forms' {
            $Ranges = Get-HubSpotIpRange -Service API
            $Ranges.service | Select-Object -Unique | Should -Be 'API'
            Get-HubSpotIpRange -Service API -Simple | Should -Be $Ranges.cidr
        }
    }

    Context 'Data Studio' -Skip:$SkipEnterprise {
        It 'Creates, fills, renames and deletes a JSON data source' {
            $Source = New-HubSpotDataSource -Name "PSHubSpot E2E $Stamp" -Column ([ordered]@{ id = 'INTEGER'; name = 'STRING' }) -RecordId id -Data @{ id = 1; name = 'one' }
            try {
                "id,name`n1,uno`n2,two" | ConvertFrom-Csv | Add-HubSpotDataSourceRecord -Id $Source.datasourceId | Should -Not -BeNullOrEmpty
                (Set-HubSpotDataSource -Id $Source.datasourceId -Name "PSHubSpot E2E $Stamp renamed").datasourceName | Should -Be "PSHubSpot E2E $Stamp renamed"
                $Read = Get-HubSpotDataSource -Id $Source.datasourceId
                $Read.datasourceType | Should -Be 'JSON'
                $Read.columns.name | Sort-Object | Should -Be 'id', 'name'
            } finally {
                Remove-HubSpotDataSource -Id $Source.datasourceId -Confirm:$false
            }
        }
    }

    Context 'Commerce' -Skip:$SkipEnterprise {
        It 'Prices a product in a new price book and sells it with a payment link' {
            $Product = New-HubSpotObject -ObjectType products -Properties @{ name = "PSHubSpot E2E $Stamp"; price = 10 }
            $PriceBook = New-HubSpotPriceBook -Name "PSHubSpot E2E $Stamp" -Currency USD
            try {
                $Item = Add-HubSpotPriceBookItem -PriceBookId $PriceBook.id -ProductId $Product.id
                (Set-HubSpotPriceBookItem -PriceBookId $PriceBook.id -Id $Item.id -Price @{ USD = 12.5 }).pricing.prices.price | Should -Be '12.5'
                (Enable-HubSpotPriceBook -Id $PriceBook.id).status | Should -Be 'active'
                (Test-HubSpotPriceBook -Id $PriceBook.id).isValid | Should -BeTrue
                $LineItem = @{ mode = 'FROM_PRODUCT'; productId = $Product.id; quantity = 1; pricing = @{ pricingModel = 'FLAT'; prices = @(@{ currencyCode = 'USD'; price = '12.5' }) } }
                $Link = New-HubSpotPaymentLink -Name "PSHubSpot E2E $Stamp" -Currency USD -LineItem $LineItem -State OFF
                (Set-HubSpotPaymentLink -Id $Link.id -Properties @{ expirationSettings = @{ maxPurchases = 1 } }).expirationSettings.maxPurchases | Should -Be 1
                (Get-HubSpotPaymentLink -CreatedAfter (Get-Date).AddMinutes(-10)).id | Should -Contain $Link.id
                Remove-HubSpotPaymentLink -Id $Link.id -Confirm:$false
                (Disable-HubSpotPriceBook -Id $PriceBook.id).status | Should -Be 'inactive'
                Remove-HubSpotPriceBookItem -PriceBookId $PriceBook.id -Id $Item.id -Confirm:$false
            } finally {
                Remove-HubSpotPriceBook -Id $PriceBook.id -Confirm:$false
                Remove-HubSpotObject -ObjectType products -Id $Product.id -Confirm:$false
            }
        }
    }

    Context 'App settings' -Skip:$SkipApp {
        It 'Adds, updates and removes a media bridge oEmbed domain' {
            Set-HubSpotAuth -AccessToken (ConvertTo-SecureString $env:PSHUBSPOT_E2E_ACCESSTOKEN -AsPlainText -Force) -DeveloperApiKey (ConvertTo-SecureString $env:PSHUBSPOT_E2E_DEVELOPERAPIKEY -AsPlainText -Force)
            $App = $env:PSHUBSPOT_E2E_APPID
            $Domain = New-HubSpotMediaBridgeOEmbedDomain -AppId $App -Scheme "https://$Stamp.example.com/*" -Url "https://$Stamp.example.com/oembed"
            try {
                (Get-HubSpotMediaBridgeOEmbedDomain -AppId $App).id | Should -Contain $Domain.id
                ($Domain | Set-HubSpotMediaBridgeOEmbedDomain -AppId $App -Scheme "https://$Stamp.example.com/v/*" -Url "https://$Stamp.example.com/oembed" -Discovery).endpoints.discovery | Should -BeTrue
            } finally {
                $Domain | Remove-HubSpotMediaBridgeOEmbedDomain -AppId $App -Confirm:$false
            }
            (Get-HubSpotMediaBridgeOEmbedDomain -AppId $App).id | Should -Not -Contain $Domain.id
        }

        It 'Adds, reads and removes functions on a new custom workflow action' {
            $App = $env:PSHUBSPOT_E2E_APPID
            $Labels = @{ en = @{ actionName = "PSHubSpot E2E $Stamp"; actionDescription = 'E2E'; inputFieldLabels = @{ account = 'Account' } } }
            $Field = @{ isRequired = $false; typeDefinition = @{ name = 'account'; type = 'enumeration'; fieldType = 'select'; optionsUrl = 'https://example.com/options' }; supportedValueTypes = @('STATIC_VALUE') }
            $Action = New-HubSpotWorkflowAction -AppId $App -ActionUrl 'https://example.com/action' -ObjectTypes CONTACT -InputFields $Field -Labels $Labels
            try {
                $Source = 'exports.main = (event, callback) => { callback({ webhookUrl: event.webhookUrl, body: "{}" }); }'
                Set-HubSpotWorkflowActionFunction -AppId $App -DefinitionId $Action.id -FunctionType PRE_ACTION_EXECUTION -Source $Source | Out-Null
                (Set-HubSpotWorkflowActionFunction -AppId $App -DefinitionId $Action.id -FunctionType PRE_FETCH_OPTIONS -FunctionId account -Source $Source).id | Should -Be 'account'
                (Get-HubSpotWorkflowActionFunction -AppId $App -DefinitionId $Action.id).functionType | Sort-Object | Should -Be 'PRE_ACTION_EXECUTION', 'PRE_FETCH_OPTIONS'
                (Get-HubSpotWorkflowActionFunction -AppId $App -DefinitionId $Action.id -FunctionType PRE_FETCH_OPTIONS -FunctionId account).functionSource | Should -Be $Source
                Remove-HubSpotWorkflowActionFunction -AppId $App -DefinitionId $Action.id -FunctionType PRE_FETCH_OPTIONS -FunctionId account -Confirm:$false
                (Get-HubSpotWorkflowActionFunction -AppId $App -DefinitionId $Action.id).functionType | Should -Be 'PRE_ACTION_EXECUTION'
            } finally {
                Remove-HubSpotWorkflowAction -AppId $App -DefinitionId $Action.id -Confirm:$false
            }
        }

        It 'Subscribes the app to a paused webhook event, resumes it and deletes it' {
            $App = $env:PSHUBSPOT_E2E_APPID
            #? Active subscriptions need a webhook URL: set one only for an app without settings
            $HasSettings = [bool](Get-HubSpotWebhookSetting -AppId $App -ErrorAction SilentlyContinue)
            if(-not $HasSettings){ Set-HubSpotWebhookSetting -AppId $App -TargetUrl 'https://example.com/pshubspot-e2e' -MaxConcurrentRequests 1 | Out-Null }
            $Subscription = New-HubSpotWebhookSubscription -AppId $App -EventType deal.propertyChange -PropertyName "pshubspot_e2e_$Stamp" -Active $false
            try {
                (Get-HubSpotWebhookSubscription -AppId $App -Id $Subscription.id).active | Should -BeFalse
                ($Subscription | Set-HubSpotWebhookSubscription -AppId $App -Active $true).active | Should -BeTrue
            } finally {
                $Subscription | Remove-HubSpotWebhookSubscription -AppId $App -Confirm:$false
                if(-not $HasSettings){ Remove-HubSpotWebhookSetting -AppId $App -Confirm:$false }
            }
        }
    }

    Context 'OAuth app' -Skip:$SkipOAuth {
        BeforeAll {
            $ClientSecret = ConvertTo-SecureString $env:PSHUBSPOT_E2E_CLIENTSECRET -AsPlainText -Force
            $RefreshToken = ConvertTo-SecureString $env:PSHUBSPOT_E2E_REFRESHTOKEN -AsPlainText -Force
        }
        AfterAll {
            Set-HubSpotAuth -AccessToken (ConvertTo-SecureString $env:PSHUBSPOT_E2E_ACCESSTOKEN -AsPlainText -Force)
        }

        It 'Gets an access token with the refresh token and introspects both tokens' {
            Set-HubSpotAuth -ClientId $env:PSHUBSPOT_E2E_CLIENTID -ClientSecret $ClientSecret -RefreshToken $RefreshToken
            $Token = Get-HubSpotOAuthToken
            $Token.client_id | Should -Be $env:PSHUBSPOT_E2E_CLIENTID
            $Token.token_use | Should -Be 'access_token'
            (Get-HubSpotOAuthToken -Token $RefreshToken -TokenType refresh_token).active | Should -BeTrue
            { Get-HubSpotContact -Limit 1 -ErrorAction Stop } | Should -Not -Throw
        }

        It 'Journals a contact through a filtered subscription and a snapshot' {
            Set-HubSpotAuth -ClientId $env:PSHUBSPOT_E2E_CLIENTID -ClientSecret $ClientSecret -RefreshToken $RefreshToken
            $PortalId = (Get-HubSpotOAuthToken).hub_id
            $Contact = New-HubSpotContact -Properties @{ email = "pshubspot-journal-$Stamp@example.com" }
            $Created.Add($Contact.id)
            #? The journal uses the app's own token (client credentials grant)
            Set-HubSpotAuth -ClientId $env:PSHUBSPOT_E2E_CLIENTID -ClientSecret $ClientSecret -Scope 'developer.webhooks_journal.read', 'developer.webhooks_journal.subscriptions.read', 'developer.webhooks_journal.subscriptions.write', 'developer.webhooks_journal.snapshots.read', 'developer.webhooks_journal.snapshots.write'
            $Subscription = Set-HubSpotWebhookJournalSubscription -Type OBJECT -PortalId $PortalId -ObjectTypeId 0-1 -Actions CREATE, UPDATE -Properties email
            try {
                (Get-HubSpotWebhookJournalSubscription -Id $Subscription.id).portalId | Should -Be $PortalId
                $Filter = New-HubSpotWebhookJournalFilter -SubscriptionId $Subscription.id -Conditions @{ filterType = 'CRM_OBJECT_PROPERTY'; property = 'email'; operator = 'IS_NOT_EMPTY' }
                ($Filter | Get-HubSpotWebhookJournalFilter).id | Should -Be $Filter.filterId
                $Filter | Remove-HubSpotWebhookJournalFilter -Confirm:$false
                $Snapshot = New-HubSpotWebhookSnapshot -PortalId $PortalId -ObjectTypeId 0-1 -ObjectId $Contact.id -Properties email
                $Deadline = (Get-Date).AddSeconds(60)
                do { Start-Sleep -Seconds 2; $Status = $Snapshot | Get-HubSpotWebhookJournalStatus } while($Status.status -notin 'SUCCESS', 'FAILED' -and (Get-Date) -lt $Deadline)
                $Status.status | Should -Be 'SUCCESS'
                (Get-HubSpotWebhookJournal -Earliest).url | Should -Match '^https://'
            } finally {
                Remove-HubSpotWebhookJournalSubscription -Id $Subscription.id -Confirm:$false
                Set-HubSpotAuth -AccessToken (ConvertTo-SecureString $env:PSHUBSPOT_E2E_ACCESSTOKEN -AsPlainText -Force)
            }
        }
    }

    Context 'Enterprise features' -Skip:$SkipEnterprise {
        It 'Creates a campaign with an asset and a budget item, then deletes it' {
            $Campaign = New-HubSpotCampaign -Name "PSHubSpot E2E $Stamp" -StartDate (Get-Date) -Properties @{ hs_notes = 'E2E' }
            $Mail = New-HubSpotMarketingEmail -Name "PSHubSpot E2E $Stamp campaign" -Subject 'Campaign'
            try {
                (Set-HubSpotCampaign $Campaign.id @{ hs_campaign_status = 'active' }).properties.hs_campaign_status | Should -Be 'active'
                Add-HubSpotCampaignAsset -CampaignId $Campaign.id -AssetType MARKETING_EMAIL -AssetId $Mail.id
                (Get-HubSpotCampaignAsset -CampaignId $Campaign.id -AssetType MARKETING_EMAIL).id | Should -Be $Mail.id
                $Item = New-HubSpotCampaignBudgetItem -CampaignId $Campaign.id -Name 'Ads' -Amount 100 -Order 1
                (Get-HubSpotCampaignBudget -CampaignId $Campaign.id).budgetItems.id | Should -Be $Item.id
            } finally {
                Remove-HubSpotCampaign -CampaignId $Campaign.id -Confirm:$false
                Remove-HubSpotMarketingEmail -EmailId $Mail.id -Confirm:$false
            }
            Get-HubSpotCampaign -Name "PSHubSpot E2E $Stamp" | Should -BeNullOrEmpty
        }

        It 'Creates a custom object with a record, then archives and purges it' {
            $Schema = New-HubSpotSchema -Name "pshs_e2e_$Stamp" -SingularLabel "E2E $Stamp" -PluralLabel "E2E $Stamp items" -Properties @{ name = 'model'; label = 'Model'; type = 'string'; fieldType = 'text' } -PrimaryDisplayProperty model
            try {
                $Record = New-HubSpotObject -ObjectType $Schema.objectTypeId -Properties @{ model = 'Roadster' }
                (Get-HubSpotObject -ObjectType $Schema.objectTypeId -Id $Record.id -Properties model).properties.model | Should -Be 'Roadster'
                Remove-HubSpotObject -ObjectType $Schema.objectTypeId -Id $Record.id -Confirm:$false
            } finally {
                Remove-HubSpotSchema -ObjectType $Schema.objectTypeId -Confirm:$false
                Remove-HubSpotSchema -ObjectType $Schema.fullyQualifiedName -Purge -Confirm:$false
            }
        }

        It 'Creates, replaces and deletes a deal pipeline' {
            $Stages = @{ label = 'Open'; displayOrder = 0; metadata = @{ probability = '0.2' } }, @{ label = 'Won'; displayOrder = 1; metadata = @{ probability = '1.0' } }
            $Pipeline = New-HubSpotPipeline -ObjectType deals -Label "PSHubSpot E2E $Stamp" -Stages $Stages
            try {
                $Replaced = Set-HubSpotPipeline -ObjectType deals -PipelineId $Pipeline.id -Label "PSHubSpot E2E $Stamp" -DisplayOrder 9 -Stages ($Stages + @{ label = 'Lost'; displayOrder = 2; metadata = @{ probability = '0.0' } })
                $Replaced.stages.label | Should -Be 'Open', 'Won', 'Lost'
            } finally {
                Remove-HubSpotPipeline -ObjectType deals -PipelineId $Pipeline.id -Confirm:$false
            }
        }

        It 'Splits a deal with its owner (deal splits must be on in the account)' {
            $Owner = (Get-HubSpotOwner | Select-Object -First 1).id
            $Pipeline = Get-HubSpotPipeline -ObjectType deals | Select-Object -First 1
            $Deal = New-HubSpotObject -ObjectType deals -Properties @{ dealname = "PSHubSpot E2E $Stamp"; amount = 100; hubspot_owner_id = $Owner; pipeline = $Pipeline.id; dealstage = $Pipeline.stages[0].id }
            try {
                $Split = (Set-HubSpotDealSplit -DealId $Deal.id -Splits @{ ownerId = $Owner; percentage = 1 }).splits[0]
                (Get-HubSpotDealSplit -DealId $Deal.id).splits.id | Should -Contain $Split.id
            } finally {
                Remove-HubSpotObject -ObjectType deals -Id $Deal.id -Confirm:$false
            }
        }

        It 'Creates a HubDB table with rows, publishes, filters and archives it' {
            $Columns = @{ id = 1; name = 'title'; label = 'Title'; type = 'TEXT'; options = @() }, @{ id = 2; name = 'price'; label = 'Price'; type = 'NUMBER'; options = @() }
            $Table = New-HubSpotHubDbTable -Name "pshs_e2e_$Stamp" -Label "PSHubSpot E2E $Stamp" -Columns $Columns
            try {
                1..3 | ForEach-Object { @{ values = @{ title = "Row $_"; price = $_ } } } | New-HubSpotHubDbRow -Table $Table.id | Should -HaveCount 3
                Publish-HubSpotHubDbTable -Table $Table.id | Out-Null
                (Get-HubSpotHubDbRow -Table $Table.id -Filter @{ price__gt = 1 } -Sort '-price').values.title | Should -Be 'Row 3', 'Row 2'
            } finally {
                Remove-HubSpotHubDbTable -Table $Table.id -Confirm:$false
            }
        }

        It 'Defines a custom event, sends occurrences for a contact and reads them back' {
            $ContactId = (New-HubSpotContact -Properties @{ email = "pshubspot-e2e-$Stamp-events@example.com" }).id
            $Created.Add($ContactId)
            $Definition = New-HubSpotEventDefinition -Label "PSHubSpot E2E $Stamp" -PrimaryObject CONTACT -Properties @{ label = 'Plan'; name = 'plan'; type = 'string' }
            try {
                'basic', 'pro' | ForEach-Object { [PSCustomObject]@{ EventName = $Definition.fullyQualifiedName; ObjectId = $ContactId; Properties = @{ plan = $_ } } } | Send-HubSpotEvent
                #? Events take a few seconds to be readable
                $Deadline = (Get-Date).AddMinutes(1)
                do{
                    Start-Sleep -Seconds 5
                    $Events = @(Get-HubSpotEvent -ObjectType contact -ObjectId $ContactId -EventType $Definition.fullyQualifiedName)
                }while($Events.Count -lt 2 -and (Get-Date) -lt $Deadline)
                $Events.properties.plan | Sort-Object | Should -Be 'basic', 'pro'
            } finally {
                Remove-HubSpotEventDefinition -Name $Definition.name -Confirm:$false
            }
        }
    }
}