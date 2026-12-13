function New-HubSpotSequence {
    <#
    .SYNOPSIS
        Creates a sales sequence
    .DESCRIPTION
        Creates a sequence owned by the service account (service keys only).
        Each step needs stepOrder, actionType (EMAIL, TASK, ADAPTIVE_CONTAINER or FINISH_ENROLLMENT), branchNumber, delayMillis, dynamic and variants.
        Email steps use variants with an emailPattern (an email template's ID); other tasks have a taskPattern on the step. HubSpot adds a FINISH_ENROLLMENT step at the end.
        -Settings needs eligibleFollowUpDays, sellingStrategy, the send window and task minutes (minutes after midnight), individualTaskRemindersEnabled, useThreadedFollowUps and unenrollmentSettings.
    .OUTPUTS
        PSCustomObject. The sequence, with its steps and settings.
    .EXAMPLE
        $Settings = @{
            eligibleFollowUpDays = 'BUSINESS_DAYS'; sellingStrategy = 'LEAD_BASED'; sendWindowStartMinute = 480; sendWindowEndMinute = 1080
            taskCreationMinute = 480; taskReminderMinute = 480; individualTaskRemindersEnabled = $false; useThreadedFollowUps = $false
            unenrollmentSettings = @{ emailSettings = @{ criteria = 'ALL'; sellingStrategy = 'LEAD_BASED' }; meetingSettings = @{ criteria = 'ALL'; sellingStrategy = 'LEAD_BASED' } }
        }
        $Step = @{ stepOrder = 0; actionType = 'TASK'; branchNumber = 0; delayMillis = 0; dynamic = $false; variants = @(); taskPattern = @{ taskType = 'CALL'; taskPriority = 'HIGH'; subject = 'Intro call' } }
        New-HubSpotSequence -Name 'Follow up' -Steps $Step -Settings $Settings
    .LINK
        https://developers.hubspot.com/docs/api-reference/latest/automation/sequences/guide
    .LINK
        https://developers.hubspot.com/docs/api-reference/latest/automation/sequences/create-sequence
    #>
    [CmdletBinding(SupportsShouldProcess)]
    param (
        [Parameter(Mandatory, Position = 0)]
        [string]
        #The sequence's name
        $Name,
        [Parameter(Mandatory)]
        [hashtable[]]
        #The sequence's steps
        $Steps,
        [Parameter(Mandatory)]
        [hashtable]
        #The sequence's settings
        $Settings,
        [hashtable[]]
        #Steps that wait for others (branchNumber, dependencyType, reliesOnStepOrder, requiredByStepOrder)
        $Dependencies = @(),
        [hashtable]
        #Enrollment triggers: numberOfOpens and numberOfClicks
        $EngagementTriggers,
        [string]
        #The folder to put the sequence in
        $FolderId,
        [switch]
        #Makes the sequence dynamic
        $Dynamic
    )

    $Body = @{ name = $Name; steps = $Steps; settings = $Settings; dependencies = $Dependencies; dynamic = [bool]$Dynamic }
    if($EngagementTriggers){ $Body.engagementTriggers = $EngagementTriggers }
    if($FolderId){ $Body.folderId = $FolderId }
    if($PSCmdlet.ShouldProcess($Name, 'Create sequence')){
        (Invoke-HubSpotRestMethod -Uri 'automation/sequences/2026-09/serviceaccounts/sequences' -Method Post -Body $Body).sequence
    }
}
