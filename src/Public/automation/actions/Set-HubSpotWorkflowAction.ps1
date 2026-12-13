function Set-HubSpotWorkflowAction {
    <#
    .SYNOPSIS
        Updates a custom workflow action
    .DESCRIPTION
        Changes the given fields of a custom workflow action definition, and with -RequiresObject whether it needs an enrolled record.
        Uses the developer API key (see Set-HubSpotAuth -DeveloperApiKey).
    .OUTPUTS
        PSCustomObject. The updated definition.
    .EXAMPLE
        Set-HubSpotWorkflowAction -AppId 123456 -DefinitionId 281786260 -Published $true
    .LINK
        https://developers.hubspot.com/docs/api-reference/latest/automation/workflow-actions/definitions/update-action-definition
    .LINK
        https://developers.hubspot.com/docs/api-reference/latest/automation/workflow-actions/definitions/set-object-requirement
    #>
    [CmdletBinding(SupportsShouldProcess)]
    param (
        [Parameter(Mandatory, Position = 0)]
        [string]
        #The app's ID
        $AppId,
        [Parameter(Mandatory, Position = 1, ValueFromPipelineByPropertyName)]
        [Alias('id')]
        [string]
        #The definition's ID
        $DefinitionId,
        [string]
        #The URL HubSpot sends the action's requests to
        $ActionUrl,
        [bool]
        #Whether users can add the action to workflows
        $Published,
        [bool]
        #Whether the action needs an enrolled record
        $RequiresObject,
        [hashtable]
        #Other fields to change, e.g inputFields, outputFields, labels, objectTypes
        $Properties
    )

    process {
        # shortcut: the documented automation/actions/2026-09 path returns 404 (December 2026), switch to it once it works
        $Uri = "automation/v4/actions/$AppId/$DefinitionId"
        $Body = @{}
        if($Properties){ foreach($Key in $Properties.Keys){ $Body[$Key] = $Properties[$Key] } }
        if($ActionUrl){ $Body.actionUrl = $ActionUrl }
        if($PSBoundParameters.ContainsKey('Published')){ $Body.published = $Published }
        if(-not $PSCmdlet.ShouldProcess("workflow action $DefinitionId", 'Update')){ return }
        if($PSBoundParameters.ContainsKey('RequiresObject')){
            Invoke-HubSpotRestMethod -Uri "$Uri/requires-object" -Method Post -Body @{ requiresObject = $RequiresObject } -UseDeveloperApiKey
        }
        if($Body.Count){
            Invoke-HubSpotRestMethod -Uri $Uri -Method Patch -Body $Body -UseDeveloperApiKey
        }
    }
}
