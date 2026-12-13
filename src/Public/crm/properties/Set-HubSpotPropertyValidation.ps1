function Set-HubSpotPropertyValidation {
    <#
    .SYNOPSIS
        Sets a validation rule on a CRM property
    .DESCRIPTION
        Creates or replaces one validation rule of a property, e.g a maximum length or a regular expression.
    .EXAMPLE
        Set-HubSpotPropertyValidation -ObjectTypeId 0-1 -Name favourite_colour -RuleType MAX_LENGTH -RuleArguments 20
    .EXAMPLE
        Set-HubSpotPropertyValidation -ObjectTypeId 0-1 -Name customer_ref -RuleType REGEX -RuleArguments '^C\d{6}$'
    .LINK
        https://developers.hubspot.com/docs/api-reference/latest/crm/property-validations/guide
    #>
    [CmdletBinding(SupportsShouldProcess)]
    param (
        [Parameter(Mandatory)]
        [string]
        #The object type ID, e.g 0-1 for contacts
        $ObjectTypeId,
        [Parameter(Mandatory, ValueFromPipelineByPropertyName)]
        [string]
        #The property name
        $Name,
        [Parameter(Mandatory)]
        [ValidateSet('AFTER_DATETIME_DURATION', 'AFTER_DURATION', 'ALPHANUMERIC', 'BEFORE_DATETIME_DURATION', 'BEFORE_DURATION', 'DAYS_OF_WEEK', 'DECIMAL', 'DOMAIN', 'EMAIL', 'EMAIL_ALLOWED_DOMAINS', 'EMAIL_BLOCKED_DOMAINS', 'END_DATE', 'END_DATETIME', 'FORMAT', 'MAX_LENGTH', 'MAX_NUMBER', 'MIN_LENGTH', 'MIN_NUMBER', 'PHONE_NUMBER_WITH_EXPLICIT_COUNTRY_CODE', 'REGEX', 'SPECIAL_CHARACTERS', 'START_DATE', 'START_DATETIME', 'URL', 'URL_ALLOWED_DOMAINS', 'URL_BLOCKED_DOMAINS', 'WHITESPACE')]
        [string]
        #The rule type
        $RuleType,
        [Parameter(Mandatory)]
        [string[]]
        #The rule's arguments, e.g 20 for MAX_LENGTH
        $RuleArguments,
        [Parameter()]
        [switch]
        #Normalizes values (e.g trims whitespace) before validating them
        $ApplyNormalization
    )

    process {
        if($PSCmdlet.ShouldProcess("$ObjectTypeId property $Name", "Set $RuleType validation")){
            $Body = @{ ruleArguments = @($RuleArguments) }
            #? Only sent when asked for, some rule types (e.g MAX_LENGTH) reject the setting
            if($ApplyNormalization){ $Body.shouldApplyNormalization = $true }
            Invoke-HubSpotRestMethod -Uri "crm/property-validations/2026-09/$ObjectTypeId/$Name/rule-type/$RuleType" -Method Put -Body $Body
        }
    }
}
