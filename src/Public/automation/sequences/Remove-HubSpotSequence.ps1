function Remove-HubSpotSequence {
    <#
    .SYNOPSIS
        Deletes a sales sequence
    .DESCRIPTION
        Deletes a service account's sequence. A sequence with active enrollments is only deleted with -Force.
    .OUTPUTS
        None.
    .EXAMPLE
        Get-HubSpotSequence -Name 'Old follow up' | Remove-HubSpotSequence
    .LINK
        https://developers.hubspot.com/docs/api-reference/latest/automation/sequences/guide
    .LINK
        https://developers.hubspot.com/docs/api-reference/latest/automation/sequences/delete-sequence
    #>
    [CmdletBinding(SupportsShouldProcess, ConfirmImpact = 'High')]
    param (
        [Parameter(Mandatory, Position = 0, ValueFromPipelineByPropertyName)]
        [Alias('id')]
        [string]
        #The sequence's ID
        $SequenceId,
        [switch]
        #Deletes the sequence even if contacts are enrolled in it
        $Force
    )

    process {
        if($PSCmdlet.ShouldProcess($SequenceId, 'Delete sequence')){
            Invoke-HubSpotRestMethod -Uri "automation/sequences/2026-09/serviceaccounts/sequences/$SequenceId" -Method Delete -Query @{ overrideActiveEnrollment = [bool]$Force }
        }
    }
}
