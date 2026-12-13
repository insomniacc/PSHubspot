<#
    Generates the object specific commands (Get/Search/New/Set/Remove-HubSpot<Noun>) in src/Public/crm/objects/<type>.
    Each one is a thin wrapper around the matching *-HubSpotObject template function with a fixed -ObjectType.
    The object types come from the CRM object specs (2026-09) in https://github.com/HubSpot/HubSpot-public-api-spec-collection
    Run it again after changing the list or the template below, then run ./Build.ps1 -Documentation.
#>
$ObjectTypes = [ordered]@{
    #Type name             = Noun, label (plural), example property
    appointments           = 'Appointment',        'appointments',         'hs_appointment_name'
    calls                  = 'Call',               'calls',                'hs_call_title'
    carts                  = 'Cart',               'carts',                'hs_cart_name'
    commerce_payments      = 'CommercePayment',    'commerce payments',    'hs_initial_amount'
    communications         = 'Communication',      'communications (SMS, WhatsApp and LinkedIn messages)', 'hs_communication_body'
    companies              = 'Company',            'companies',            'name'
    contacts               = 'Contact',            'contacts',             'email'
    contracts              = 'Contract',           'contracts',            'hs_name'
    courses                = 'Course',             'courses',              'hs_course_name'
    deals                  = 'Deal',               'deals',                'dealname'
    discounts              = 'Discount',           'discounts',            'hs_label'
    emails                 = 'Email',              'email engagements',    'hs_email_subject'
    feedback_submissions   = 'FeedbackSubmission', 'feedback submissions', 'hs_content'
    forecasts              = 'Forecast',           'forecasts',            'hs_object_id'
    fees                   = 'Fee',                'fees',                 'hs_label'
    goal_targets           = 'GoalTarget',         'goal targets',         'hs_goal_name'
    invoices               = 'Invoice',            'invoices',             'hs_currency'
    leads                  = 'Lead',               'leads',                'hs_lead_name'
    line_items             = 'LineItem',           'line items',           'name'
    listings               = 'Listing',            'listings',             'hs_name'
    meetings               = 'Meeting',            'meeting engagements',  'hs_meeting_title'
    notes                  = 'Note',               'notes',                'hs_note_body'
    orders                 = 'Order',              'orders',               'hs_order_name'
    partner_clients        = 'PartnerClient',      'partner clients',      'hs_name'
    partner_services       = 'PartnerService',     'partner services',     'hs_name'
    postal_mail            = 'PostalMail',         'postal mail engagements', 'hs_postal_mail_body'
    products               = 'Product',            'products',             'name'
    projects               = 'Project',            'projects',             'hs_name'
    quotes                 = 'Quote',              'quotes',               'hs_title'
    services               = 'Service',            'services',             'hs_name'
    subscriptions          = 'Subscription',       'commerce subscriptions', 'hs_name'
    tasks                  = 'Task',               'tasks',                'hs_task_subject'
    taxes                  = 'Tax',                'taxes',                'hs_label'
    tickets                = 'Ticket',             'tickets',              'subject'
    #? 'users' is the CRM user object, HubSpotUser is kept for the account users API (settings)
    users                  = 'CrmUser',            'CRM user records',     'hs_internal_user_id'
}

#? Types the API only reads
$ReadOnlyTypes = 'forecasts'
#? Guide pages (under api-reference/latest/crm/) where they are not objects/<type>/guide
$Activities = 'calls', 'emails', 'meetings', 'notes', 'postal_mail', 'tasks'
$Guides = @{ goal_targets = 'objects/goals/guide'; subscriptions = 'objects/commerce-subscriptions/guide'; partner_clients = 'understanding-the-crm'; partner_services = 'understanding-the-crm' }

$Templates = [ordered]@{
    Get    = @{ Synopsis = 'Retrieves {1} from HubSpot'; Description = 'Gets a record by ID (or by a unique property with -IdProperty), or lists all {1}.'; Example = "Get-HubSpot{0} -Limit 10 -Properties {2}`n        Returns 10 {1} with the {2} property"; DefaultSet = 'List'; Binding = '' }
    Search = @{ Synopsis = 'Searches {1} in HubSpot'; Description = 'Searches {1} with filters, a text query and sorting.'; Example = "Search-HubSpot{0} -Filter @{{ propertyName = '{2}'; operator = 'HAS_PROPERTY' }} -Limit 10`n        Returns 10 {1} that have a value for {2}"; DefaultSet = ''; Binding = '' }
    New    = @{ Synopsis = 'Creates a record in HubSpot {1}'; Description = 'Creates a record with the given properties, optionally associated with other records.'; Example = "New-HubSpot{0} -Properties @{{ {2} = 'Example' }}"; DefaultSet = ''; Binding = 'SupportsShouldProcess' }
    Set    = @{ Synopsis = 'Updates a record in HubSpot {1}'; Description = 'Updates the given properties of a record, found by ID or by a unique property with -IdProperty.'; Example = "Set-HubSpot{0} -Id 123 -Properties @{{ {2} = 'Example' }}"; DefaultSet = ''; Binding = 'SupportsShouldProcess' }
    Remove = @{ Synopsis = 'Archives (deletes) a record in HubSpot {1}'; Description = 'Moves a record to the recycle bin (restorable for 90 days), or permanently deletes it with -GDPR.'; Example = "Remove-HubSpot{0} -Id 123"; DefaultSet = 'Archive'; Binding = "SupportsShouldProcess, ConfirmImpact = 'High'" }
}

$Root = Join-Path ($PSScriptRoot | Split-Path -Parent) 'src/Public/crm/objects'
foreach($Type in $ObjectTypes.Keys){
    $Noun, $Label, $Property = $ObjectTypes[$Type]
    $Guide = if($Guides[$Type]){ $Guides[$Type] }elseif($Type -in $Activities){ "activities/$($Type -replace '_', '-')/guide" }else{ "objects/$($Type -replace '_', '-')/guide" }
    $Folder = Join-Path $Root $Type
    [void](New-Item $Folder -ItemType Directory -Force)
    foreach($Verb in $Templates.Keys){
        if($Type -in $ReadOnlyTypes -and $Verb -notin 'Get', 'Search'){ continue }
        $Template = $Templates[$Verb]
        $Binding = @($Template.Binding; if($Template.DefaultSet){ "DefaultParameterSetName = '$($Template.DefaultSet)'" }) | Where-Object { $_ }
        $Name = "$Verb-HubSpot$Noun"
        $Content = @"
function $Name {
    <#
    .SYNOPSIS
        $($Template.Synopsis -f $Noun, $Label, $Property)
    .DESCRIPTION
        $($Template.Description -f $Noun, $Label, $Property)
    .NOTES
        Uses $Verb-HubSpotObject as a template function, with -ObjectType $Type.
    .EXAMPLE
        $($Template.Example -f $Noun, $Label, $Property)
    .LINK
        https://developers.hubspot.com/docs/api-reference/latest/crm/$Guide
    #>
$(if($Template.Binding){ "    [Diagnostics.CodeAnalysis.SuppressMessageAttribute('PSShouldProcess', '')]`n" })    [CmdletBinding($($Binding -join ', '))]
    param ()
    DynamicParam { Import-HubSpotTemplateParameter $Verb-HubSpotObject }

    process {
        $Verb-HubSpotObject -ObjectType '$Type' @PSBoundParameters
    }
}
"@
        [System.IO.File]::WriteAllText((Join-Path $Folder "$Name.ps1"), $Content.Replace("`r`n", "`n"), [System.Text.UTF8Encoding]::new($false))
    }
}
Write-Host "Generated the object functions in $Root"
