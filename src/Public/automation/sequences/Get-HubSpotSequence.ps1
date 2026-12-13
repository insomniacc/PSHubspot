function Get-HubSpotSequence {
    <#
    .SYNOPSIS
        Retrieves sales sequences
    .DESCRIPTION
        Lists sequences, optionally filtered by name, or returns one sequence with its steps and settings.
        Without -UserId the service account's sequences are returned (service keys); with -UserId, the sequences of that user (Sales or Service Hub Professional).
    .OUTPUTS
        PSCustomObject. Sequences with id, name, userId, createdAt and updatedAt; one sequence also has steps and settings.
    .EXAMPLE
        Get-HubSpotSequence -Name 'Follow up'
    .EXAMPLE
        Get-HubSpotSequence -SequenceId 952896710 -UserId 51005861
    .LINK
        https://developers.hubspot.com/docs/api-reference/latest/automation/sequences/guide
    .LINK
        https://developers.hubspot.com/docs/api-reference/latest/automation/sequences/list-sequences
    #>
    [CmdletBinding(DefaultParameterSetName = 'List')]
    param (
        [Parameter(Mandatory, Position = 0, ParameterSetName = 'Id', ValueFromPipelineByPropertyName)]
        [Alias('id')]
        [string]
        #The sequence's ID
        $SequenceId,
        [Parameter(ParameterSetName = 'List')]
        [string]
        #Only returns sequences whose name contains this text
        $Name,
        [string]
        #The HubSpot user whose sequences are returned, instead of the service account's
        $UserId,
        [Parameter(ParameterSetName = 'List')]
        [int]
        #The maximum number of sequences to return
        $Limit = 0
    )

    process {
        $Uri = if($UserId){ 'automation/sequences/2026-09' }else{ 'automation/sequences/2026-09/serviceaccounts/sequences' }
        if($SequenceId){
            Invoke-HubSpotRestMethod -Uri "$Uri/$SequenceId" -Query @{ userId = $UserId }
        }else{
            Invoke-HubSpotRestMethod -Uri $Uri -Query @{ userId = $UserId; name = $Name; limit = 100 } -Paginate -Limit $Limit
        }
    }
}
