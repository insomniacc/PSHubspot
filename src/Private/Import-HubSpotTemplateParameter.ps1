function Import-HubSpotTemplateParameter {
    <#
        Returns a template function's parameters (except ObjectType and the common parameters) as dynamic parameters.
        Used by object specific commands, e.g DynamicParam { Import-HubSpotTemplateParameter Get-HubSpotObject }
    #>
    [CmdletBinding()]
    param (
        [Parameter(Mandatory)]
        [string]
        $TemplateFunction
    )

    $Excluded = @([System.Management.Automation.PSCmdlet]::CommonParameters) + @([System.Management.Automation.PSCmdlet]::OptionalCommonParameters) + 'ObjectType'
    $Dictionary = [System.Management.Automation.RuntimeDefinedParameterDictionary]::new()
    foreach($Parameter in (Get-Command $TemplateFunction).Parameters.Values){
        if($Parameter.Name -notin $Excluded){
            $Dictionary.Add($Parameter.Name, [System.Management.Automation.RuntimeDefinedParameter]::new($Parameter.Name, $Parameter.ParameterType, $Parameter.Attributes))
        }
    }
    $Dictionary
}
