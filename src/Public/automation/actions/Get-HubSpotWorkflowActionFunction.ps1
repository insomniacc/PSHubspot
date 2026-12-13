function Get-HubSpotWorkflowActionFunction {
    <#
    .SYNOPSIS
        Retrieves a custom workflow action's functions
    .DESCRIPTION
        Lists the function types of a custom workflow action, or with -FunctionType returns that function's source.
        Uses the developer API key (see Set-HubSpotAuth -DeveloperApiKey).
    .OUTPUTS
        PSCustomObject. Functions with functionType, and with -FunctionType, functionSource.
    .EXAMPLE
        Get-HubSpotWorkflowActionFunction -AppId 123456 -DefinitionId 281786260 -FunctionType PRE_ACTION_EXECUTION
    .LINK
        https://developers.hubspot.com/docs/api-reference/latest/automation/workflow-actions/functions/get-functions
    #>
    [CmdletBinding()]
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
        [ValidateSet('PRE_ACTION_EXECUTION', 'PRE_FETCH_OPTIONS', 'POST_FETCH_OPTIONS', 'POST_ACTION_EXECUTION')]
        [string]
        #The function's type
        $FunctionType,
        [string]
        #The function's ID: for PRE_FETCH_OPTIONS and POST_FETCH_OPTIONS, the input field's name
        $FunctionId
    )

    process {
        # shortcut: the documented automation/actions/2026-09 path returns 404 (December 2026), switch to it once it works
        $Uri = "automation/v4/actions/$AppId/$DefinitionId/functions"
        if($FunctionType){
            Invoke-HubSpotRestMethod -Uri "$Uri/$FunctionType$(if($FunctionId){ "/$FunctionId" })" -UseDeveloperApiKey
        }else{
            (Invoke-HubSpotRestMethod -Uri $Uri -UseDeveloperApiKey).results
        }
    }
}
