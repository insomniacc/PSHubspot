function Set-HubSpotWorkflowActionFunction {
    <#
    .SYNOPSIS
        Adds or replaces a custom workflow action's function
    .DESCRIPTION
        Sets the JavaScript source of a custom workflow action's function, which HubSpot runs before the action's request or after fetching options or executing.
        Uses the developer API key (see Set-HubSpotAuth -DeveloperApiKey).
    .OUTPUTS
        PSCustomObject. The function's functionType (and id).
    .EXAMPLE
        Set-HubSpotWorkflowActionFunction -AppId 123456 -DefinitionId 281786260 -FunctionType PRE_ACTION_EXECUTION -Source (Get-Content ./pre.js -Raw)
    .LINK
        https://developers.hubspot.com/docs/api-reference/latest/automation/workflow-actions/functions/add-function
    .LINK
        https://developers.hubspot.com/docs/api-reference/latest/automation/workflow-actions/functions/update-function
    #>
    [CmdletBinding(SupportsShouldProcess)]
    param (
        [Parameter(Mandatory, Position = 0)]
        [string]
        #The app's ID
        $AppId,
        [Parameter(Mandatory, Position = 1)]
        [string]
        #The definition's ID
        $DefinitionId,
        [Parameter(Mandatory)]
        [ValidateSet('PRE_ACTION_EXECUTION', 'PRE_FETCH_OPTIONS', 'POST_FETCH_OPTIONS', 'POST_ACTION_EXECUTION')]
        [string]
        #The function's type
        $FunctionType,
        [Parameter(Mandatory)]
        [string]
        #The function's JavaScript source
        $Source,
        [string]
        #The function's ID: for PRE_FETCH_OPTIONS and POST_FETCH_OPTIONS, the input field's name
        $FunctionId
    )

    if($PSCmdlet.ShouldProcess("workflow action $DefinitionId", "Set $FunctionType function")){
        # shortcut: the documented automation/actions/2026-09 path returns 404 (December 2026), switch to it once it works
        $Uri = "automation/v4/actions/$AppId/$DefinitionId/functions/$FunctionType$(if($FunctionId){ "/$FunctionId" })"
        Invoke-HubSpotRestMethod -Uri $Uri -Method Put -Body $Source -ContentType 'text/plain; charset=utf-8' -UseDeveloperApiKey
    }
}
