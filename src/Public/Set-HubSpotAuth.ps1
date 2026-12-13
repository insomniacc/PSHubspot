function Set-HubSpotAuth {
    <#
    .SYNOPSIS
        Sets HubSpot authentication for the current session.
    .DESCRIPTION
        Applies module scope authentication for PSHubSpot, used by every other command.
        -AccessToken takes a private app (legacy app) access token, a service key, or an OAuth access token obtained elsewhere.
        -ClientId and -ClientSecret use an OAuth app: with -RefreshToken the refresh token grant, otherwise the client credentials grant. Tokens are renewed automatically.
        -DeveloperApiKey is only needed for app management APIs (e.g webhook subscriptions), it can be set alongside any of the above or on its own.
    .EXAMPLE
        Set-HubSpotAuth -AccessToken (Read-Host -AsSecureString -Prompt "Access token")
        Uses a private app access token or service key
    .EXAMPLE
        Set-HubSpotAuth -AccessToken (Get-Secret -Name HubSpotToken) -DeveloperApiKey (Get-Secret -Name HubSpotDevKey)
        Uses secrets stored with Microsoft.PowerShell.SecretManagement, plus a developer API key for app management APIs
    .EXAMPLE
        Set-HubSpotAuth -ClientId $ClientId -ClientSecret $ClientSecret -RefreshToken $RefreshToken
        Uses an OAuth app, the access token is requested now and renewed automatically
    .EXAMPLE
        Get-HubSpotAuth | Set-HubSpotAuth
        Restores an authentication object, e.g in a new runspace
    .LINK
        https://developers.hubspot.com/docs/apps/developer-platform/build-apps/authentication/overview
    #>
    [Diagnostics.CodeAnalysis.SuppressMessageAttribute('PSUseShouldProcessForStateChangingFunctions', '')]
    [CmdletBinding(DefaultParameterSetName = 'AccessToken')]
    param (
        [Parameter(Mandatory, ParameterSetName = 'AccessToken')]
        [SecureString]
        #A private app access token, service key or OAuth access token
        $AccessToken,
        [Parameter(Mandatory, ParameterSetName = 'OAuth')]
        [string]
        #OAuth app client ID
        $ClientId,
        [Parameter(Mandatory, ParameterSetName = 'OAuth')]
        [SecureString]
        #OAuth app client secret
        $ClientSecret,
        [Parameter(ParameterSetName = 'OAuth')]
        [SecureString]
        #OAuth refresh token, without it the client credentials grant is used
        $RefreshToken,
        [Parameter(ParameterSetName = 'OAuth')]
        [string[]]
        #Scopes to request with the client credentials grant
        $Scope,
        [Parameter(ParameterSetName = 'AccessToken')]
        [Parameter(ParameterSetName = 'OAuth')]
        [Parameter(Mandatory, ParameterSetName = 'DeveloperApiKey')]
        [SecureString]
        #Developer API key, used by app management APIs (e.g webhooks)
        $DeveloperApiKey,
        [Parameter(ParameterSetName = 'AccessToken')]
        [Parameter(ParameterSetName = 'OAuth')]
        [Parameter(ParameterSetName = 'DeveloperApiKey')]
        [ValidateRange(0, 10)]
        [int]
        #How many times a rate limited (429) or transient failure (503, and for non POST calls 502, 504 and connection failures) is retried
        $MaxRetries = 5,
        [Parameter(ParameterSetName = 'AccessToken')]
        [Parameter(ParameterSetName = 'OAuth')]
        [Parameter(ParameterSetName = 'DeveloperApiKey')]
        [int]
        #Timeout for each web call in seconds, by default there is none
        $WebCallTimeoutSeconds,
        [Parameter(ParameterSetName = 'AccessToken')]
        [Parameter(ParameterSetName = 'OAuth')]
        [Parameter(ParameterSetName = 'DeveloperApiKey')]
        [string]
        #A proxy to use, including the port e.g http://proxy:8080. By default the system proxy is used.
        $ProxyUri,
        [Parameter(ParameterSetName = 'AccessToken')]
        [Parameter(ParameterSetName = 'OAuth')]
        [Parameter(ParameterSetName = 'DeveloperApiKey')]
        [PSCredential]
        #Credential for -ProxyUri, the current user's credentials are used without it
        $ProxyCredential,
        [Parameter(Mandatory, ParameterSetName = 'AuthObject', ValueFromPipeline)]
        #An authentication object returned by Get-HubSpotAuth
        $AuthObject
    )

    process {
        if($AuthObject){
            $Script:HubSpotAuth = $AuthObject
            return
        }

        #? Splatted into every web call
        $WebParameters = @{}
        if($WebCallTimeoutSeconds -gt 0){
            if($PSVersionTable.PSVersion -ge [version]'7.4'){
                $WebParameters.ConnectionTimeoutSeconds = $WebCallTimeoutSeconds
                $WebParameters.OperationTimeoutSeconds = $WebCallTimeoutSeconds
            }else{
                $WebParameters.TimeoutSec = $WebCallTimeoutSeconds
            }
        }
        if($ProxyUri){
            $WebParameters.Proxy = $ProxyUri
            if($ProxyCredential){ $WebParameters.ProxyCredential = $ProxyCredential }else{ $WebParameters.ProxyUseDefaultCredentials = $true }
        }

        $NewAuth = @{
            Type            = $PSCmdlet.ParameterSetName
            BaseUrl         = 'https://api.hubapi.com'
            AccessToken     = $AccessToken
            DeveloperApiKey = $DeveloperApiKey
            ClientId        = $ClientId
            ClientSecret    = $ClientSecret
            RefreshToken    = $RefreshToken
            Scope           = $Scope
            Expires         = $null
            MaxRetries      = $MaxRetries
            WebParameters   = $WebParameters
        }

        $PreviousAuth = $Script:HubSpotAuth
        $Script:HubSpotAuth = $NewAuth
        if($NewAuth.Type -eq 'OAuth'){
            #? Requests the first token now, so a wrong client ID or secret fails here rather than on the next command
            try{
                Assert-HubSpotAuth
            }catch{
                $Script:HubSpotAuth = $PreviousAuth
                Throw $_.Exception.Message
            }
        }
        Write-Verbose "HubSpot $($NewAuth.Type) authentication has been set"
    }
}
