function New-HubSpotWorkflowAction {
    <#
    .SYNOPSIS
        Creates a custom workflow action
    .DESCRIPTION
        Defines a custom workflow action for an app: HubSpot calls -ActionUrl when a workflow runs the action.
        Actions are unpublished until -Published is given. Functions are added with Set-HubSpotWorkflowActionFunction.
        Uses the developer API key (see Set-HubSpotAuth -DeveloperApiKey).
    .OUTPUTS
        PSCustomObject. The definition.
    .EXAMPLE
        $Labels = @{ en = @{ actionName = 'Send to ERP'; actionDescription = 'Sends the contact to the ERP'; inputFieldLabels = @{ account = 'Account' } } }
        $Field = @{ isRequired = $true; typeDefinition = @{ name = 'account'; type = 'string'; fieldType = 'text' }; supportedValueTypes = @('STATIC_VALUE') }
        New-HubSpotWorkflowAction -AppId 123456 -ActionUrl 'https://example.com/hubspot' -ObjectTypes CONTACT -InputFields $Field -Labels $Labels
    .LINK
        https://developers.hubspot.com/docs/api-reference/latest/automation/workflow-actions/custom-action-guide
    .LINK
        https://developers.hubspot.com/docs/api-reference/latest/automation/workflow-actions/definitions/create-action-definition
    #>
    [CmdletBinding(SupportsShouldProcess)]
    param (
        [Parameter(Mandatory, Position = 0)]
        [string]
        #The app's ID
        $AppId,
        [Parameter(Mandatory)]
        [string]
        #The URL HubSpot sends the action's requests to
        $ActionUrl,
        [Parameter(Mandatory)]
        [string[]]
        #The object types of workflows the action is available in, e.g CONTACT, DEAL
        $ObjectTypes,
        [Parameter(Mandatory)]
        [hashtable[]]
        #The action's input fields, each with isRequired, typeDefinition and supportedValueTypes
        $InputFields,
        [Parameter(Mandatory)]
        [hashtable]
        #The action's labels by language, e.g @{ en = @{ actionName = '...'; inputFieldLabels = @{...} } }
        $Labels,
        [hashtable]
        #Other fields of the definition, e.g outputFields, executionRules, objectRequestOptions
        $Properties,
        [switch]
        #Publishes the action, so users can add it to workflows
        $Published
    )

    $Body = @{ actionUrl = $ActionUrl; objectTypes = $ObjectTypes; inputFields = $InputFields; labels = $Labels; published = [bool]$Published; functions = @() }
    if($Properties){ foreach($Key in $Properties.Keys){ $Body[$Key] = $Properties[$Key] } }
    if($PSCmdlet.ShouldProcess("app $AppId", 'Create workflow action')){
        # shortcut: the documented automation/actions/2026-09 path returns 404 (December 2026), switch to it once it works
        Invoke-HubSpotRestMethod -Uri "automation/v4/actions/$AppId" -Method Post -Body $Body -UseDeveloperApiKey
    }
}
