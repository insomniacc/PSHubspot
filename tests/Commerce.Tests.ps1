#? Imported during discovery, InModuleScope needs the module loaded
Import-Module (Join-Path ($PSScriptRoot | Split-Path -Parent) 'src/PSHubSpot.psd1') -Force -ErrorAction Stop

InModuleScope PSHubSpot { Describe 'Commerce' {
    BeforeEach {
        Mock Invoke-HubSpotRestMethod { [PSCustomObject]@{ id = '1'; results = @('r') } }
    }

    It 'Always sends customProperties when updating a price book' {
        Set-HubSpotPriceBook -Id 1 -Description '' | Out-Null
        Should -Invoke Invoke-HubSpotRestMethod -ParameterFilter { $Method -eq 'Patch' -and $Body.customProperties.Count -eq 0 -and $Body.description -eq '' -and -not $Body.ContainsKey('name') }
    }

    It 'Adds piped products in one batch' {
        '1', '2' | Add-HubSpotPriceBookItem -PriceBookId 9 | Should -Be 'r'
        Should -Invoke Invoke-HubSpotRestMethod -Times 1 -Exactly -ParameterFilter { $Uri -eq 'commerce/price-books/2026-09/price-books/9/items/batch/create' -and $Body.inputs.Count -eq 2 -and $Body.inputs[1].productId -eq '2' }
    }

    It 'Sends item prices as strings' {
        Set-HubSpotPriceBookItem -PriceBookId 9 -Id 1, 2 -Price @{ USD = 12.5 } -BillingFrequency MONTHLY | Out-Null
        Should -Invoke Invoke-HubSpotRestMethod -Times 1 -Exactly -ParameterFilter { $Uri -like '*/items/batch/update' -and $Body.inputs.Count -eq 2 -and $Body.inputs[0].properties.pricing.prices[0].price -eq '12.5' -and $Body.inputs[0].properties.pricing.prices[0].price -is [string] -and $Body.inputs[0].properties.billingFrequency -eq 'MONTHLY' }
    }

    It 'Fills in the required payment link settings' {
        New-HubSpotPaymentLink -Name n -Currency USD -LineItem @{ mode = 'CUSTOM' } -Properties @{ isOneTimeUseEnabled = $true } | Out-Null
        Should -Invoke Invoke-HubSpotRestMethod -ParameterFilter { $Body.state -eq 'ON' -and $Body.lineItems.Count -eq 1 -and $Body.taxes.Count -eq 0 -and $Body.isOneTimeUseEnabled -and -not $Body.enableDefaultCheckoutFees }
    }

    It 'Filters payment links by time in epoch milliseconds' {
        Get-HubSpotPaymentLink -CreatedAfter ([datetime]::new(2026, 1, 1, 0, 0, 0, [DateTimeKind]::Utc)) | Out-Null
        Should -Invoke Invoke-HubSpotRestMethod -ParameterFilter { $Paginate -and $Query.createdAfter -eq 1767225600000 -and -not $Query.ContainsKey('updatedAfter') }
    }

    It 'Reads price books and their items by ID or as a list' {
        Get-HubSpotPriceBook 1, 2 -Archived | Out-Null
        Should -Invoke Invoke-HubSpotRestMethod -Times 2 -Exactly -ParameterFilter { $Uri -like 'commerce/price-books/2026-09/price-books/?' -and $Query.archived }
        Get-HubSpotPriceBook -Limit 5 | Out-Null
        Should -Invoke Invoke-HubSpotRestMethod -ParameterFilter { $Uri -eq 'commerce/price-books/2026-09/price-books' -and $Paginate -and $Limit -eq 5 }
        Get-HubSpotPriceBookItem -PriceBookId 1 -Id 7 -Property price | Out-Null
        Should -Invoke Invoke-HubSpotRestMethod -ParameterFilter { $Uri -eq 'commerce/price-books/2026-09/price-books/1/items/7' -and $Query.properties -eq 'price' }
        Get-HubSpotPriceBookItem -PriceBookId 1 | Out-Null
        Should -Invoke Invoke-HubSpotRestMethod -ParameterFilter { $Uri -eq 'commerce/price-books/2026-09/price-books/1/items' -and $Paginate }
    }
} }
