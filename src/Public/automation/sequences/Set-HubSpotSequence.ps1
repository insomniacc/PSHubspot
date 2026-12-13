function Set-HubSpotSequence {
    <#
    .SYNOPSIS
        Replaces a sales sequence
    .DESCRIPTION
        Replaces a service account's sequence with a whole new definition: name, steps and settings are all required, as for New-HubSpotSequence.
    .OUTPUTS
        PSCustomObject. The updated sequence.
    .EXAMPLE
        Set-HubSpotSequence -SequenceId 952896710 -Name 'Follow up (v2)' -Steps $Steps -Settings $Settings
    .LINK
        https://developers.hubspot.com/docs/api-reference/latest/automation/sequences/guide
    .LINK
        https://developers.hubspot.com/docs/api-reference/latest/automation/sequences/update-sequence
    #>
    [CmdletBinding(SupportsShouldProcess)]
    param (
        [Parameter(Mandatory, Position = 0, ValueFromPipelineByPropertyName)]
        [Alias('id')]
        [string]
        #The sequence's ID
        $SequenceId,
        [Parameter(Mandatory)]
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

    process {
        $Body = @{ name = $Name; steps = $Steps; settings = $Settings; dependencies = $Dependencies; dynamic = [bool]$Dynamic }
        if($EngagementTriggers){ $Body.engagementTriggers = $EngagementTriggers }
        if($FolderId){ $Body.folderId = $FolderId }
        if($PSCmdlet.ShouldProcess($SequenceId, 'Replace sequence')){
            Invoke-HubSpotRestMethod -Uri "automation/sequences/2026-09/serviceaccounts/sequences/$SequenceId" -Method Put -Body $Body
        }
    }
}
