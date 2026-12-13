function Remove-HubSpotObject {
    <#
    .SYNOPSIS
        Archives (deletes) a CRM record of any object type
    .DESCRIPTION
        Moves a record to the recycle bin, it can be restored in HubSpot for 90 days.
        -GDPR permanently deletes the record instead, and for contacts also blocks its email address from being recreated.
        Object specific commands (e.g Remove-HubSpotContact) use this as a template function.
    .EXAMPLE
        Remove-HubSpotObject -ObjectType contacts -Id 51
    .EXAMPLE
        Get-HubSpotContact -Id 'maria@example.com' -IdProperty email | Remove-HubSpotContact -Confirm:$false
    .EXAMPLE
        Remove-HubSpotObject -ObjectType contacts -Id 'maria@example.com' -IdProperty email -GDPR
        Permanently deletes a contact for a GDPR request
    .LINK
        https://developers.hubspot.com/docs/api-reference/latest/crm/understanding-the-crm
    #>
    [CmdletBinding(SupportsShouldProcess, ConfirmImpact = 'High', DefaultParameterSetName = 'Archive')]
    param (
        [Parameter(Mandatory)]
        [string]
        #The object type name (e.g contacts) or ID (e.g 0-1, or 2-123456 for a custom object)
        $ObjectType,
        [Parameter(Mandatory, ValueFromPipelineByPropertyName)]
        [string]
        #The record ID, or with -GDPR the value of the -IdProperty property
        $Id,
        [Parameter(Mandatory, ParameterSetName = 'GDPR')]
        [switch]
        #Permanently deletes the record (GDPR delete) instead of archiving it
        $GDPR,
        [Parameter(ParameterSetName = 'GDPR')]
        [string]
        #With -GDPR, a unique property to find the record by instead of its ID, e.g email
        $IdProperty
    )

    process {
        if($GDPR){
            if($PSCmdlet.ShouldProcess("$ObjectType $Id", 'Permanently delete (GDPR)')){
                $Body = @{ objectId = $Id }
                if($IdProperty){ $Body.idProperty = $IdProperty }
                Invoke-HubSpotRestMethod -Uri "crm/objects/2026-09/$ObjectType/gdpr-delete" -Method Post -Body $Body
            }
        }elseif($PSCmdlet.ShouldProcess("$ObjectType $Id", 'Archive')){
            Invoke-HubSpotRestMethod -Uri "crm/objects/2026-09/$ObjectType/$([uri]::EscapeDataString($Id))" -Method Delete
        }
    }
}
