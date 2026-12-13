function New-HubSpotAssociation {
    <#
    .SYNOPSIS
        Associates two CRM records
    .DESCRIPTION
        Without -AssociationTypeId the default (unlabelled) association is created. With it, the association gets that label, see Get-HubSpotAssociationLabel for the type IDs.
        For many records at once use Invoke-HubSpotAssociationBatch.
    .OUTPUTS
        PSCustomObject. The association(s) between the records.
    .EXAMPLE
        New-HubSpotAssociation -ObjectType contacts -Id 51 -ToObjectType companies -ToId 1001
        Creates the default association between a contact and a company
    .EXAMPLE
        New-HubSpotAssociation -ObjectType contacts -Id 51 -ToObjectType companies -ToId 1001 -AssociationTypeId 1
        Makes the company the contact's primary company (HubSpot defined type 1)
    .EXAMPLE
        New-HubSpotAssociation -ObjectType deals -Id 7 -ToObjectType contacts -ToId 51 -AssociationTypeId 42 -AssociationCategory USER_DEFINED
        Associates with a custom label
    .LINK
        https://developers.hubspot.com/docs/api-reference/latest/crm/associations/associate-records/guide
    #>
    [CmdletBinding(SupportsShouldProcess)]
    param (
        [Parameter(Mandatory)]
        [string]
        #The object type of the record, e.g contacts
        $ObjectType,
        [Parameter(Mandatory, ValueFromPipelineByPropertyName)]
        [string]
        #The record ID
        $Id,
        [Parameter(Mandatory)]
        [string]
        #The object type of the record to associate with, e.g companies
        $ToObjectType,
        [Parameter(Mandatory)]
        [string]
        #The ID of the record to associate with
        $ToId,
        [Parameter()]
        [int]
        #The association type (label) ID, from Get-HubSpotAssociationLabel
        $AssociationTypeId,
        [Parameter()]
        [ValidateSet('HUBSPOT_DEFINED', 'USER_DEFINED', 'INTEGRATOR_DEFINED', 'WORK')]
        [string]
        #The category of -AssociationTypeId
        $AssociationCategory = 'HUBSPOT_DEFINED'
    )

    process {
        if(-not $PSCmdlet.ShouldProcess("$ObjectType $Id", "Associate with $ToObjectType $ToId")){ return }
        if($PSBoundParameters.ContainsKey('AssociationTypeId')){
            #? A one element array, so the JSON body is an array as the API expects
            $Body = ConvertTo-Json -InputObject @(@{ associationCategory = $AssociationCategory; associationTypeId = $AssociationTypeId }) -Compress
            Invoke-HubSpotRestMethod -Uri "crm/objects/2026-09/$ObjectType/$Id/associations/$ToObjectType/$ToId" -Method Put -Body $Body
        }else{
            Invoke-HubSpotRestMethod -Uri "crm/objects/2026-09/$ObjectType/$Id/associations/default/$ToObjectType/$ToId" -Method Put
        }
    }
}
