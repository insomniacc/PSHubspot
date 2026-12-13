# Authentication

`Set-HubSpotAuth` sets authentication for the session. Secrets are passed as SecureStrings, so they can come from `Read-Host -AsSecureString` or [SecretManagement](https://learn.microsoft.com/powershell/utility-modules/secretmanagement/overview) instead of being written in scripts.

| Credential | Use | Command |
|---|---|---|
| Service key, static auth app token, legacy private app token | Most scripts and automation (HubSpot recommends a service key for scripts against one account) | `Set-HubSpotAuth -AccessToken $Token` |
| OAuth app with a refresh token | Apps installed in other accounts | `Set-HubSpotAuth -ClientId $Id -ClientSecret $Secret -RefreshToken $Refresh` |
| OAuth app, client credentials | Server to server apps | `Set-HubSpotAuth -ClientId $Id -ClientSecret $Secret -Scope 'crm.objects.contacts.read'` |
| Developer API key | App management APIs (e.g webhook subscriptions) | `-DeveloperApiKey $Key`, alone or with any of the above |

Personal access keys are not supported: HubSpot documents them for the HubSpot CLI only, with no documented way to exchange them for an access token.

OAuth access tokens are requested when `Set-HubSpotAuth` runs (so a wrong client ID or secret fails straight away) and renewed shortly before they expire.

```powershell
Set-HubSpotAuth -AccessToken (Get-Secret -Name HubSpotToken)

# Copy the authentication into another runspace
$Auth = Get-HubSpotAuth
Start-ThreadJob { Import-Module PSHubSpot; $using:Auth | Set-HubSpotAuth; Get-HubSpotContact -Limit 1 }
```

Other options: `-MaxRetries` (default 5), `-WebCallTimeoutSeconds`, `-ProxyUri` and `-ProxyCredential`.

# Rate limits and errors

HubSpot limits how many calls an app makes in a rolling 10 seconds, per second (search) and per day. When a call is rate limited (429) the module waits for the window to reset and tries again, up to `-MaxRetries` times. The daily limit is not retried. 503 responses are retried with a backoff, and so are 502 and 504 responses and connection failures for anything but POST: a POST may already have been processed (e.g a record created), so retrying it could do it twice.

A failed call writes a non-terminating error with HubSpot's message, category and correlation ID (include this in HubSpot support requests), and returns nothing. Use `-ErrorAction Stop` to throw instead:

```powershell
try{
    Set-HubSpotContact -Id 51 -Properties @{ not_a_property = 1 } -ErrorAction Stop
}catch{
    $_.Exception.Message
    # HubSpot: Property values were not valid: [...PROPERTY_DOESNT_EXIST...] (VALIDATION_ERROR) CorrelationId: ... [PATCH https://api.hubapi.com/crm/objects/2026-09/contacts/51]
}
```

# CRM records

Every CRM object type has `Get`, `Search`, `New`, `Set` and `Remove` commands, e.g `Get-HubSpotContact`, `Search-HubSpotDeal`. The `*-HubSpotObject` commands they are built on work with any object type, including custom objects (`-ObjectType 2-123456`) and type IDs (`0-1`).

| Type | Noun | Type | Noun |
|---|---|---|---|
| appointments | Appointment | listings | Listing |
| calls | Call | meetings | Meeting |
| carts | Cart | notes | Note |
| commerce_payments | CommercePayment | orders | Order |
| communications | Communication | partner_clients | PartnerClient |
| companies | Company | partner_services | PartnerService |
| contacts | Contact | postal_mail | PostalMail |
| contracts | Contract | products | Product |
| courses | Course | projects | Project |
| deals | Deal | quotes | Quote |
| discounts | Discount | services | Service |
| emails | Email | subscriptions | Subscription |
| feedback_submissions | FeedbackSubmission | tasks | Task |
| fees | Fee | taxes | Tax |
| goal_targets | GoalTarget | tickets | Ticket |
| invoices | Invoice | users | CrmUser |
| leads | Lead | line_items | LineItem |

## Getting records

```powershell
Get-HubSpotContact                                    # every contact, following pagination
Get-HubSpotContact -Limit 10 -Properties email,phone   # HubSpot only returns a few default properties unless asked
Get-HubSpotContact -Id 51
Get-HubSpotContact -Id 'maria@example.com' -IdProperty email
Get-HubSpotDeal -Id 7 -Associations contacts,companies -PropertiesWithHistory dealstage
Get-HubSpotContact -Archived                          # records in the recycle bin
```

## Searching

`-Filter` filters must all match. For OR, pass several `-FilterGroups`: a record matches if any group matches. HubSpot returns at most 10,000 results for one search, and new or changed records can take a few seconds to appear.

```powershell
Search-HubSpotContact -Filter @{ propertyName = 'lifecyclestage'; operator = 'EQ'; value = 'customer' }, @{ propertyName = 'createdate'; operator = 'GTE'; value = '2026-01-01' }

Search-HubSpotTicket -FilterGroups @{ filters = @(@{ propertyName = 'hs_ticket_priority'; operator = 'EQ'; value = 'HIGH' }) }, @{ filters = @(@{ propertyName = 'subject'; operator = 'CONTAINS_TOKEN'; value = 'urgent' }) }

Search-HubSpotDeal -Query 'renewal' -Sorts @{ propertyName = 'amount'; direction = 'DESCENDING' } -Properties dealname,amount -Limit 20
```

## Creating, updating and deleting

```powershell
$Company = New-HubSpotCompany -Properties @{ name = 'Acme'; domain = 'acme.example' }
Set-HubSpotCompany -Id $Company.id -Properties @{ industry = 'COMPUTER_SOFTWARE' }

# Commands take records from the pipeline by their id
Search-HubSpotContact -Filter @{ propertyName = 'email'; operator = 'CONTAINS_TOKEN'; value = '*@old.example' } | Remove-HubSpotContact

Remove-HubSpotContact -Id 'maria@example.com' -IdProperty email -GDPR   # permanent GDPR delete
Merge-HubSpotObject -ObjectType contacts -PrimaryId 51 -MergeId 101
```

`Remove`, `Merge` and GDPR deletes ask for confirmation, use `-Confirm:$false` in scripts. All commands that change data support `-WhatIf`.

## Batches

`Invoke-HubSpotObjectBatch` creates, reads, updates, upserts or archives any number of records, 100 per call. A record that fails writes an error, the rest of the batch still completes.

```powershell
Import-Csv contacts.csv | ForEach-Object { @{ id = $_.Email; idProperty = 'email'; properties = @{ firstname = $_.First; lastname = $_.Last } } } |
    Invoke-HubSpotObjectBatch -ObjectType contacts -Action Upsert

Get-HubSpotContact -Limit 500 | Invoke-HubSpotObjectBatch -ObjectType contacts -Action Read -Properties email,hs_lead_status
```

# Associations

Associations link CRM records, e.g a contact to its companies. Each association has one or more types (labels): HubSpot's own (e.g type 1, Primary company) and custom labels.

```powershell
# Default (unlabelled) association, and a labelled one
New-HubSpotAssociation -ObjectType contacts -Id 51 -ToObjectType companies -ToId 1001
New-HubSpotAssociation -ObjectType contacts -Id 51 -ToObjectType companies -ToId 1002 -AssociationTypeId 1

# Associated records, piped into the object commands
Get-HubSpotAssociation -ObjectType deals -Id 7 -ToObjectType contacts | Get-HubSpotContact -Properties email

# Many records at once (1000 per call)
Get-HubSpotContact -Limit 200 | Invoke-HubSpotAssociationBatch -ObjectType contacts -ToObjectType companies -Action Read

Remove-HubSpotAssociation -ObjectType contacts -Id 51 -ToObjectType companies -ToId 1001
```

Custom labels and limits on how many records can be associated:

```powershell
Get-HubSpotAssociationLabel -ObjectType contacts -ToObjectType companies
$Label = New-HubSpotAssociationLabel -ObjectType contacts -ToObjectType companies -Name 'decision_maker' -Label 'Decision maker'
$TypeId = ($Label | Where-Object fromObjectTypeId -eq '0-1').typeId   # one type per direction

# HubSpot needs the original -Name to rename a label
Set-HubSpotAssociationLabel -ObjectType contacts -ToObjectType companies -AssociationTypeId $TypeId -Name 'decision_maker' -Label 'Key decision maker'

Set-HubSpotAssociationLimit -ObjectType contacts -ToObjectType companies -AssociationTypeId $TypeId -Category USER_DEFINED -MaxToObjectIds 3 -New
```

# Properties, pipelines, lists and custom objects

```powershell
# Properties, in their own group
New-HubSpotPropertyGroup -ObjectType contacts -Name 'loyalty' -Label 'Loyalty'
New-HubSpotProperty -ObjectType contacts -Name 'tier' -Label 'Tier' -Type enumeration -FieldType select -GroupName 'loyalty' -Options @{ label = 'Gold'; value = 'gold' }, @{ label = 'Silver'; value = 'silver' }
Get-HubSpotProperty -ObjectType contacts -Name tier, email

# Pipeline stages: deal stages need a probability, ticket stages a ticketState (OPEN or CLOSED)
Get-HubSpotPipeline -ObjectType deals
New-HubSpotPipelineStage -ObjectType deals -PipelineId default -Label 'Negotiation' -DisplayOrder 4 -Metadata @{ probability = '0.7' }

# Owners, e.g to set hubspot_owner_id
$Owner = Get-HubSpotOwner -Email 'jane@example.com'
Set-HubSpotDeal -Id 7 -Properties @{ hubspot_owner_id = $Owner.id }

# Lists: static (MANUAL) lists are filled by hand, members can be piped into the object commands
$List = New-HubSpotList -Name 'Event attendees' -ObjectTypeId 0-1 -ProcessingType MANUAL
Search-HubSpotContact -Query 'example.com' | Add-HubSpotListMember -ListId $List.listId
Get-HubSpotListMember -ListId $List.listId | Get-HubSpotContact -Properties email

# Imports and exports run in the background
$Import = New-HubSpotImport -Path ./contacts.csv -ObjectTypeId 0-1 -ColumnMapping @{ 'Email' = 'email'; 'First Name' = 'firstname' }
Get-HubSpotImport -ImportId $Import.id | Select-Object state, @{ n = 'counters'; e = { $_.metadata.counters } }
$Export = Start-HubSpotExport -ObjectType contacts -Properties email, firstname
(Get-HubSpotExport -ExportId $Export.id -Status).result   # the file's URL once COMPLETE

# Custom objects (Enterprise): the objectTypeId works as -ObjectType with the *-HubSpotObject commands
$Cars = New-HubSpotSchema -Name cars -SingularLabel Car -PluralLabel Cars -Properties @{ name = 'model'; label = 'Model'; type = 'string'; fieldType = 'text' } -PrimaryDisplayProperty model
New-HubSpotObject -ObjectType $Cars.objectTypeId -Properties @{ model = 'Roadster' }
```

# Marketing

Marketing emails are created as drafts; publishing and single sends need Marketing Hub Enterprise or the transactional email add-on. Marketing events are identified by HubSpot's ID (objectId) or by the IDs of the external system that runs them.

```powershell
$Mail = New-HubSpotMarketingEmail -Name 'March newsletter' -Subject 'News for March'
Set-HubSpotMarketingEmail -EmailId $Mail.id -Draft -Subject 'News for March (updated)'   # changes only the draft
Get-HubSpotMarketingEmailRevision -EmailId $Mail.id
Get-HubSpotMarketingEmailStatistic -Start (Get-Date).AddDays(-30) -End (Get-Date) -Interval DAY

# Webinar registrations and attendance, by contact ID or email
$Webinar = New-HubSpotMarketingEvent -ExternalAccountId 'zoom-1' -ExternalEventId 'webinar-42' -Name 'Product tour' -Organizer 'Acme' -Start '2027-01-20 15:00' -End '2027-01-20 16:00'
Get-HubSpotContact -Id 123 | Add-HubSpotMarketingEventParticipant -MarketingEventId $Webinar.objectId -State register
Get-HubSpotMarketingEventParticipation -MarketingEventId $Webinar.objectId   # counts update shortly after

# Campaigns group emails, events, pages and other assets
$Campaign = New-HubSpotCampaign -Name 'Spring launch' -StartDate 2027-03-01 -EndDate 2027-05-31
Add-HubSpotCampaignAsset -CampaignId $Campaign.id -AssetType MARKETING_EMAIL -AssetId $Mail.id

# Email subscriptions, by email address (100 per call)
$Newsletter = Get-HubSpotSubscriptionType | Where-Object name -eq 'Marketing Information'
'jane@example.com', 'john@example.com' | Set-HubSpotSubscriptionStatus -SubscriptionId $Newsletter.id -Status Subscribed -LegalBasis CONSENT_WITH_NOTICE -LegalBasisExplanation 'Signed up at our event'
Get-HubSpotSubscriptionStatus 'jane@example.com'
```

# Automation

Sequences and their enrollments use the service account of a service key, or with `-UserId`, a user's. Custom workflow actions belong to an app and use the developer API key.

```powershell
Get-HubSpotSequence -Name 'Follow up' | Get-HubSpotSequencePerformance -Interval DAY
Get-HubSpotContact -Id 123 | Add-HubSpotSequenceEnrollment -SequenceId 952896710 -SenderEmail 'sales@example.com'

# A custom workflow action, with a function HubSpot runs before calling the action URL
$Labels = @{ en = @{ actionName = 'Send to ERP'; inputFieldLabels = @{ account = 'Account' } } }
$Field = @{ isRequired = $true; typeDefinition = @{ name = 'account'; type = 'string'; fieldType = 'text' }; supportedValueTypes = @('STATIC_VALUE') }
$Action = New-HubSpotWorkflowAction -AppId 123456 -ActionUrl 'https://example.com/hubspot' -ObjectTypes CONTACT -InputFields $Field -Labels $Labels
Set-HubSpotWorkflowActionFunction -AppId 123456 -DefinitionId $Action.id -FunctionType PRE_ACTION_EXECUTION -Source (Get-Content ./pre.js -Raw)
Set-HubSpotWorkflowAction -AppId 123456 -DefinitionId $Action.id -Published $true
```

# CMS

Pages, blog posts, authors, tags, landing page folders and blogs use the `*-HubSpotContent` commands with `-Type`. Pages and posts are edited as drafts and published, like HubDB tables (Content Hub or Marketing Hub Professional), which are given by ID or name.

```powershell
$Page = New-HubSpotContent -Type SitePage -Properties @{ name = 'Pricing'; slug = 'pricing'; templatePath = 'my-theme/templates/page.html' }
Set-HubSpotContent -Type SitePage -Id $Page.id -Properties @{ htmlTitle = 'Pricing | Example' } -Draft
Publish-HubSpotContent -Type SitePage -Id $Page.id -PublishDate (Get-Date).AddDays(1)
New-HubSpotContentTranslation -Type SitePage -Id $Page.id -Language fr
Get-HubSpotContent -Type BlogPost -Filter @{ name__icontains = 'release' } -Property name, url

$Columns = @{ id = 1; name = 'title'; label = 'Title'; type = 'TEXT'; options = @() }, @{ id = 2; name = 'price'; label = 'Price'; type = 'NUMBER'; options = @() }
New-HubSpotHubDbTable -Name products -Label 'Products' -Columns $Columns
Import-Csv ./products.csv | ForEach-Object { @{ values = @{ title = $_.Title; price = [double]$_.Price } } } | New-HubSpotHubDbRow -Table products
Publish-HubSpotHubDbTable -Table products
Get-HubSpotHubDbRow -Table products -Filter @{ price__gt = 10 } -Sort '-price'
Export-HubSpotHubDbTable -Table products -Path ./products.xlsx -Format XLSX

# Redirects, the developer file system and the content audit log
New-HubSpotUrlRedirect -RoutePrefix '/old-pricing' -Destination '/pricing'
if(Test-HubSpotSourceCode -Path 'my-theme/templates/home.html' -File ./home.html){ Set-HubSpotSourceCode -Path 'my-theme/templates/home.html' -File ./home.html }
Get-HubSpotContentAuditLog -EventType DELETED -Limit 20

# Media bridge apps (developer API key): media object types, their properties and schemas (-AppId on the property and schema commands), and oEmbed domains
New-HubSpotMediaBridgeObjectDefinition -AppId 123456 -MediaType VIDEO
$Video = (Get-HubSpotMediaBridgeObjectDefinition -AppId 123456 -MediaType VIDEO).objectTypeId
Get-HubSpotProperty -AppId 123456 -ObjectType $Video
New-HubSpotMediaBridgeOEmbedDomain -AppId 123456 -Scheme 'https://media.example.com/*' -Url 'https://media.example.com/oembed'
```

# Files

Files and folders of the file manager, by ID or path. Uploads and imports are private unless `-Access` says otherwise.

```powershell
New-HubSpotFileFolder -Name 2026 -ParentPath /images
Get-ChildItem ./photos -Filter *.jpg | New-HubSpotFile -FolderPath /images/2026 -Access PUBLIC_NOT_INDEXABLE
Import-HubSpotFile -Url 'https://www.example.com/logo.png' -FolderPath /images -Wait
Get-HubSpotFile -FolderId 537541106935 -Type IMG -Sort -size | Select-Object name, size, url
Save-HubSpotFile -Id 537536055520 -OutFile ./logo.png
(Get-HubSpotFileSignedUrl -Id 537536055520 -ExpirationSeconds 600).url
```

# Conversations

Inboxes, threads and their messages. Actor IDs identify users (`A-<user ID>`) and email addresses (`E-<email>`).

```powershell
$Inbox = Get-HubSpotConversationInbox | Where-Object name -eq 'Inbox'
Get-HubSpotConversationThread -InboxId $Inbox.id -Status OPEN | Set-HubSpotConversationThread -AssigneeId "A-$((Get-HubSpotUser -Id jane@example.com).id)"
Get-HubSpotConversationThread -ContactId 101 | Get-HubSpotConversationMessage
Send-HubSpotConversationMessage -ThreadId 7890 -Text 'Escalated to billing' -Comment

# Custom channels of an app (developer API key), and a token identifying a signed in visitor to the chat widget
New-HubSpotCustomChannel -AppId 123456 -Name 'SMS' -WebhookUrl 'https://example.com/hubspot' -Capabilities @{ deliveryIdentifierTypes = @('HS_PHONE_NUMBER') }
(New-HubSpotVisitorToken -Email jane@example.com).token
```

# Events

Custom events (Enterprise) are defined once, then sent with the definition's `fullyQualifiedName`. Any record's events can be read back.

```powershell
$SignedUp = New-HubSpotEventDefinition -Label 'Signed up' -PrimaryObject CONTACT -Properties @{ label = 'Plan'; name = 'plan'; type = 'string' }
Send-HubSpotEvent -EventName $SignedUp.fullyQualifiedName -Email jane@example.com -Properties @{ plan = 'pro' }
Get-HubSpotEvent -ObjectType contact -ObjectPropertyFilter @{ email = 'jane@example.com' } -EventType $SignedUp.fullyQualifiedName
```

# Webhooks

App webhooks use the developer API key. The webhooks journal uses the app's own access token (client credentials grant) with the `developer.webhooks_journal` scopes. HubSpot won't let an app list these scopes in its settings, but grants them when the token is requested.

```powershell
Set-HubSpotWebhookSetting -AppId 123456 -TargetUrl 'https://example.com/hubspot-webhooks' -MaxConcurrentRequests 10
New-HubSpotWebhookSubscription -AppId 123456 -EventType contact.propertyChange -PropertyName lifecyclestage
Get-HubSpotWebhookSubscription -AppId 123456 | Set-HubSpotWebhookSubscription -AppId 123456 -Active $false

# Journal: download the events of each entry from its url, then read on from its currentOffset
$JournalScopes = 'developer.webhooks_journal.read', 'developer.webhooks_journal.subscriptions.read', 'developer.webhooks_journal.subscriptions.write', 'developer.webhooks_journal.snapshots.read', 'developer.webhooks_journal.snapshots.write'
Set-HubSpotAuth -ClientId $ClientId -ClientSecret $ClientSecret -Scope $JournalScopes
$Entries = Get-HubSpotWebhookJournal -After $Offset -Count 100
$Entries | ForEach-Object { (Invoke-RestMethod $_.url).journalEvents }
$Offset = $Entries[-1].currentOffset
```

# Commerce

Price books hold product prices per currency. Items can only be added, changed or removed while the price book is inactive. Payment links sell line items at a checkout page (`paymentLinkUrl`).

```powershell
$PriceBook = New-HubSpotPriceBook -Name 'Partner prices' -Currency USD
$Item = Add-HubSpotPriceBookItem -PriceBookId $PriceBook.id -ProductId 464302997740
Set-HubSpotPriceBookItem -PriceBookId $PriceBook.id -Id $Item.id -Price @{ USD = 49.99 }
Enable-HubSpotPriceBook -Id $PriceBook.id

$LineItem = @{ mode = 'FROM_PRODUCT'; productId = '464302997740'; quantity = 1; pricing = @{ pricingModel = 'FLAT'; prices = @(@{ currencyCode = 'USD'; price = '49.99' }) } }
$Link = New-HubSpotPaymentLink -Name 'Workshop ticket' -Currency USD -LineItem $LineItem
Set-HubSpotPaymentLink -Id $Link.id -Properties @{ expirationSettings = @{ maxPurchases = 20 } }
```

# Meetings scheduler

Meeting links are made in HubSpot (Library > Meetings scheduler). Their free times can be read and booked through the API.

```powershell
$Link = Get-HubSpotMeetingLink -Type PERSONAL_LINK | Select-Object -First 1
Get-HubSpotMeetingLinkAvailability -Slug $Link.slug -TimeZone Europe/London
New-HubSpotMeetingBooking -Slug $Link.slug -StartTime '2026-12-15 10:00' -Duration 30 -Email maria@example.com -FirstName Maria -LastName Garcia

# A meeting in the organizer's connected calendar
New-HubSpotCalendarMeeting -OrganizerUserId 51005861 -OwnerId 51005861 -Title 'Kick-off' -StartTime '2026-12-15 10:00' -EndTime '2026-12-15 10:30' -TimeZone Europe/London
```

# Data Studio

Data sources bring external data into Data Studio, from a file or as records. A record ID column makes pushed records update the ones with the same ID.

```powershell
$Source = New-HubSpotDataSource -Name 'Signups' -Column ([ordered]@{ id = 'INTEGER'; plan = 'STRING'; signup_date = 'DATE' }) -RecordId id
Import-Csv .\signups.csv | Add-HubSpotDataSourceRecord -Id $Source.datasourceId
(Get-HubSpotDataSource -Id $Source.datasourceId).lastIngestionStatus

New-HubSpotDataSource -File (Get-Item .\sales.xlsx) -Column ([ordered]@{ region = 'STRING'; amount = 'DECIMAL' }) -SheetIndex 0
```

# IP ranges

HubSpot's IP ranges, e.g for firewall rules. Apps can subscribe a webhook URL to changes (developer API key).

```powershell
Get-HubSpotIpRange -Service API -Simple
New-HubSpotIpRangeSubscription -AppId 123456 -WebhookUrl 'https://example.com/hubspot-ip-ranges'
```

# Calling any API

`Invoke-HubSpotRestMethod` calls any HubSpot API with the session's authentication, building the query string, sending the body as JSON and, with `-Paginate`, returning the `results` of every page. `Invoke-HubSpotWebRequest` returns the raw response (status code and headers) instead.

```powershell
Invoke-HubSpotRestMethod -Uri 'crm/properties/2026-09/contacts' | Select-Object -ExpandProperty results
Invoke-HubSpotRestMethod -Uri 'crm/objects/2026-09/contacts/search' -Method Post -Body @{ query = 'maria'; limit = 100 } -Paginate -Limit 500
Invoke-HubSpotRestMethod -Uri 'app-webhooks/2026-09/12345/subscriptions' -UseDeveloperApiKey
(Invoke-HubSpotWebRequest -Uri 'crm/objects/2026-09/contacts?limit=1').Headers['X-HubSpot-RateLimit-Remaining']
```

# Known limitations

These come from HubSpot, not from the module. The commands are built from HubSpot's API reference, but couldn't be fully tested on an Enterprise trial account.

**Untested: HubSpot restricts access**
- Partner clients and partner services (`*-HubSpotPartnerClient`, `*-HubSpotPartnerService`): HubSpot returns MISSING_SCOPES even with their scopes, these are for HubSpot partners only.
- Business units (`Get-HubSpotBusinessUnit`): needs the business units add-on, whose scope can't be added on a trial.
- Transactional email (`Send-HubSpotMarketingEmail -Transactional`, `*-HubSpotSmtpToken`): needs the transactional email add-on.
- Payment account status (`Get-HubSpotPaymentAccount`), sales email templates (`*-HubSpotEmailTemplate*`) and deleting sequences (`Remove-HubSpotSequence`): HubSpot says their scopes "aren't available for public use", also for OAuth apps.
- Pipeline governance, stage permissions and approvals (`*-HubSpotPipelineStagePermission`, `*-HubSpotPipelineApproval`), and custom channel accounts and messages (`*-HubSpotCustomChannelAccount`, `*-HubSpotCustomChannelMessage`): an OAuth app can list their scopes, but HubSpot left them out when the trial account installed the app, so calls return MISSING_SCOPES.
- IP range change subscriptions (`*-HubSpotIpRangeSubscription`): HubSpot says the developer API key "does not have proper permissions", and no setting grants them.
- Timeline events (`New-HubSpotTimelineEvent`, `Resolve-HubSpotTimelineEventType`): event types are defined in a developer project's app-events component, which HubSpot only approves for technology partners' Marketplace apps.
- Blog and blog post translations (`New-HubSpotContentTranslation -Type Blog` or `BlogPost`): a blog on the account's default hs-sites domain can't get a language variant ("doesn't have permission to publish blog on domain"), and a post can only be translated into a language its blog has. Blog tag translations work.

**Untested: HubSpot fails the call**
- Marketing event app settings (`Set-HubSpotMarketingEventSetting`) return HTTP 488, for both a static auth and an OAuth app.
- Inbound calls logged with a call record (`New-HubSpotInboundCall` without `-NoEngagement`) return INTERNAL_ERROR ("Failed to create call engagement"); with `-NoEngagement` they work.
- Content audit log exports (`Export-HubSpotContentAuditLog`): HubSpot accepts the request, but no email with the file arrived, in the inbox or in spam.
- Media bridge property and property group writes (`New-HubSpotProperty -AppId`, `New-HubSpotPropertyGroup -AppId`) return "There was a problem with the request." with a body that matches the spec. Registering, object definitions, the video association and event visibility work.

**HubSpot behaves differently from its documentation (December 2026)**
- Custom workflow actions: the documented `automation/actions/2026-09` path returns 404, so the `*-HubSpotWorkflowAction*` commands use `automation/v4/actions`. They will switch once the documented path works.
- URL mappings: the URL redirects spec's `cms/url-redirects/2026-09/url-mappings` path isn't routed (HubSpot reads `url-mappings` as a redirect ID), so the `*-HubSpotUrlMapping` commands use `url-mappings/2026-09`.
- `Set-HubSpotExchangeRateVisibility` shows and hides currencies in HubSpot, but with central exchange rates on, the `visibleInUI` that `Get-HubSpotExchangeRate` returns doesn't follow it (it can stay true for a hidden currency, or false for a shown one).
- `Set-HubSpotDataSource`: HubSpot requires the data source's name when changing a JSON data source's columns or records, although the spec marks it optional, so `-Name` is mandatory there.
- `Set-HubSpotFile -IsUsableInContent $false` has no effect: HubSpot keeps `isUsableInContent` true.
- Price book items: prices are sent as strings (the spec says numbers), and setting an item's `status` to inactive fails, so the commands don't send it. Items can only be changed while their price book is inactive.

# Function Documentation

Every command has help with examples: `Get-Help Get-HubSpotContact -Full`, or see [docs/functions](functions).
