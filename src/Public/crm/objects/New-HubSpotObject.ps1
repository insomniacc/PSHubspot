function New-HubSpotObject {
    <#
    .SYNOPSIS
        Creates a CRM record of any object type
    .DESCRIPTION
        Creates a record with the given properties, optionally associated with other records.
        Use Invoke-HubSpotObjectBatch to create many records in fewer calls.
        Object specific commands (e.g New-HubSpotContact) use this as a template function.
    .OUTPUTS
        PSCustomObject. The new record.
    .EXAMPLE
        New-HubSpotObject -ObjectType contacts -Properties @{ email = 'maria@example.com'; firstname = 'Maria' }
    .EXAMPLE
        New-HubSpotObject -ObjectType notes -Properties @{ hs_note_body = 'Called'; hs_timestamp = (Get-Date).ToString('o') } -Associations @{ to = @{ id = 51 }; types = @(@{ associationCategory = 'HUBSPOT_DEFINED'; associationTypeId = 202 }) }
        Creates a note associated with contact 51 (association type 202 is note to contact)
    .LINK
        https://developers.hubspot.com/docs/api-reference/latest/crm/understanding-the-crm
    #>
    [CmdletBinding(SupportsShouldProcess)]
    param (
        [Parameter(Mandatory)]
        [string]
        #The object type name (e.g contacts) or ID (e.g 0-1, or 2-123456 for a custom object)
        $ObjectType,
        [Parameter(Mandatory, ValueFromPipelineByPropertyName)]
        [System.Collections.IDictionary]
        #The record's property values, e.g @{ email = 'maria@example.com' }
        $Properties,
        [Parameter(ValueFromPipelineByPropertyName)]
        [object[]]
        #Records to associate with, e.g @{ to = @{ id = 51 }; types = @(@{ associationCategory = 'HUBSPOT_DEFINED'; associationTypeId = 202 }) }
        $Associations
    )

    process {
        if($PSCmdlet.ShouldProcess($ObjectType, 'Create')){
            $Body = @{
                properties   = $Properties
                associations = @($Associations | Where-Object { $_ })
            }
            Invoke-HubSpotRestMethod -Uri "crm/objects/2026-09/$ObjectType" -Method Post -Body $Body
        }
    }
}
