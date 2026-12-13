function Add-HubSpotSequenceEnrollment {
    <#
    .SYNOPSIS
        Enrolls contacts in a sales sequence
    .DESCRIPTION
        Enrolls contacts in a sequence, sending from -SenderEmail, which must be an inbox connected to HubSpot by the sending user.
        Without -UserId the contacts are enrolled by the service account (service keys); with -UserId, by that user (Sales or Service Hub Professional).
    .OUTPUTS
        PSCustomObject. The enrollments, with id, toEmail, enrolledAt and updatedAt.
    .EXAMPLE
        Get-HubSpotContact -Id 123 | Add-HubSpotSequenceEnrollment -SequenceId 952896710 -SenderEmail 'sales@example.com' -UserId 51005861
    .LINK
        https://developers.hubspot.com/docs/api-reference/latest/automation/sequences/guide
    .LINK
        https://developers.hubspot.com/docs/api-reference/latest/automation/sequences/enrollment/enroll-a-contact
    #>
    [CmdletBinding(SupportsShouldProcess)]
    param (
        [Parameter(Mandatory, Position = 0, ValueFromPipelineByPropertyName)]
        [Alias('id')]
        [string]
        #The contact's ID
        $ContactId,
        [Parameter(Mandatory)]
        [string]
        #The sequence's ID
        $SequenceId,
        [Parameter(Mandatory)]
        [string]
        #The connected inbox the sequence's emails are sent from
        $SenderEmail,
        [string]
        #An alias of the sender's inbox to send from instead
        $SenderAliasAddress,
        [string]
        #The HubSpot user who enrolls the contacts, instead of the service account
        $UserId
    )

    process {
        $Body = @{ contactId = $ContactId; sequenceId = $SequenceId; senderEmail = $SenderEmail }
        if($SenderAliasAddress){ $Body.senderAliasAddress = $SenderAliasAddress }
        $Uri = if($UserId){ 'automation/sequences/2026-09/enrollments' }else{ 'automation/sequences/2026-09/serviceaccounts/enrollments' }
        if($PSCmdlet.ShouldProcess("contact $ContactId", "Enroll in sequence $SequenceId")){
            Invoke-HubSpotRestMethod -Uri $Uri -Method Post -Query @{ userId = $UserId } -Body $Body
        }
    }
}
