function Get-HubSpotConversationActor {
    <#
    .SYNOPSIS
        Retrieves the actors of conversations
    .DESCRIPTION
        Returns who an actor ID (e.g A-12345 for user 12345, E-jane@example.com for an email address) belongs to. Several IDs are read in one batch call.
    .OUTPUTS
        PSCustomObject. id, type, name, email and avatar.
    .EXAMPLE
        Get-HubSpotConversationActor -Id A-12345
    .EXAMPLE
        (Get-HubSpotConversationThread -Id 7890).assignedTo | Get-HubSpotConversationActor
    .LINK
        https://developers.hubspot.com/docs/api-reference/latest/conversations/conversations/guide
    #>
    [CmdletBinding()]
    param (
        [Parameter(Mandatory, Position = 0, ValueFromPipeline, ValueFromPipelineByPropertyName)]
        [Alias('actorId')]
        [string[]]
        #The actor IDs
        $Id,
        [Parameter()]
        [string]
        #A property to return
        $Property
    )

    begin {
        $Ids = [System.Collections.Generic.List[string]]::new()
    }
    process {
        $Ids.AddRange($Id)
    }
    end {
        if($Ids.Count -eq 1){
            Invoke-HubSpotRestMethod -Uri "conversations/conversations/2026-09/actors/$($Ids[0])" -Query @{ property = $Property }
        }elseif($Ids.Count){
            (Invoke-HubSpotRestMethod -Uri 'conversations/conversations/2026-09/actors/batch/read' -Method Post -Query @{ property = $Property } -Body @{ inputs = $Ids.ToArray() }).results
        }
    }
}
