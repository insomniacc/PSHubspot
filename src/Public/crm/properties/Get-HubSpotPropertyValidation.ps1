function Get-HubSpotPropertyValidation {
    <#
    .SYNOPSIS
        Retrieves the validation rules of CRM properties
    .DESCRIPTION
        Returns the validation rules of every property of an object type, of one property, or one rule of a property.
    .OUTPUTS
        PSCustomObject. ruleType and ruleArguments (for an object type, the rules of each property).
    .EXAMPLE
        Get-HubSpotPropertyValidation -ObjectTypeId 0-1
    .EXAMPLE
        Get-HubSpotPropertyValidation -ObjectTypeId 0-1 -Name phone -RuleType MAX_LENGTH
    .LINK
        https://developers.hubspot.com/docs/api-reference/latest/crm/property-validations/guide
    #>
    [CmdletBinding()]
    param (
        [Parameter(Mandatory)]
        [string]
        #The object type ID, e.g 0-1 for contacts
        $ObjectTypeId,
        [Parameter(ValueFromPipelineByPropertyName)]
        [string]
        #The property name, by default the rules of all properties are returned
        $Name,
        [Parameter()]
        [ValidateSet('AFTER_DATETIME_DURATION', 'AFTER_DURATION', 'ALPHANUMERIC', 'BEFORE_DATETIME_DURATION', 'BEFORE_DURATION', 'DAYS_OF_WEEK', 'DECIMAL', 'DOMAIN', 'EMAIL', 'EMAIL_ALLOWED_DOMAINS', 'EMAIL_BLOCKED_DOMAINS', 'END_DATE', 'END_DATETIME', 'FORMAT', 'MAX_LENGTH', 'MAX_NUMBER', 'MIN_LENGTH', 'MIN_NUMBER', 'PHONE_NUMBER_WITH_EXPLICIT_COUNTRY_CODE', 'REGEX', 'SPECIAL_CHARACTERS', 'START_DATE', 'START_DATETIME', 'URL', 'URL_ALLOWED_DOMAINS', 'URL_BLOCKED_DOMAINS', 'WHITESPACE')]
        [string]
        #With -Name, returns only this rule
        $RuleType
    )

    process {
        if($RuleType -and -not $Name){ Throw '-RuleType needs -Name' }
        if($RuleType){
            Invoke-HubSpotRestMethod -Uri "crm/property-validations/2026-09/$ObjectTypeId/$Name/rule-type/$RuleType"
        }elseif($Name){
            (Invoke-HubSpotRestMethod -Uri "crm/property-validations/2026-09/$ObjectTypeId/$Name").results
        }else{
            (Invoke-HubSpotRestMethod -Uri "crm/property-validations/2026-09/$ObjectTypeId").results
        }
    }
}
