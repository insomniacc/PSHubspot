function New-HubSpotList {
    <#
    .SYNOPSIS
        Creates a list (segment)
    .DESCRIPTION
        Creates a list of records. MANUAL lists are filled with Add-HubSpotListMember, DYNAMIC lists keep their members in step with -FilterBranch,
        SNAPSHOT lists are filled once from -FilterBranch and then managed manually.
    .OUTPUTS
        PSCustomObject. The new list.
    .EXAMPLE
        New-HubSpotList -Name 'Event attendees' -ObjectTypeId 0-1 -ProcessingType MANUAL
    .EXAMPLE
        $Filter = @{
            filterBranchType = 'OR'; filterBranchOperator = 'OR'; filters = @()
            filterBranches = @(@{
                filterBranchType = 'AND'; filterBranchOperator = 'AND'; filterBranches = @()
                filters = @(@{ filterType = 'PROPERTY'; property = 'lifecyclestage'; operation = @{ operationType = 'ENUMERATION'; operator = 'IS_ANY_OF'; values = @('customer') } })
            })
        }
        New-HubSpotList -Name 'Customers' -ObjectTypeId 0-1 -ProcessingType DYNAMIC -FilterBranch $Filter
    .LINK
        https://developers.hubspot.com/docs/api-reference/latest/crm/lists/guide
    #>
    [CmdletBinding(SupportsShouldProcess)]
    param (
        [Parameter(Mandatory)]
        [string]
        #The list's name, unique in the account
        $Name,
        [Parameter(Mandatory)]
        [string]
        #The object type ID of the list's records, e.g 0-1 for contacts or 0-2 for companies
        $ObjectTypeId,
        [Parameter(Mandatory)]
        [ValidateSet('MANUAL', 'DYNAMIC', 'SNAPSHOT')]
        [string]
        #How the list's members are managed
        $ProcessingType,
        [Parameter()]
        [hashtable]
        #The filters of a DYNAMIC or SNAPSHOT list: an OR branch holding AND branches, see the example
        $FilterBranch,
        [Parameter()]
        [string]
        #The ID of the folder to create the list in
        $FolderId,
        [Parameter()]
        [hashtable]
        #Other list settings sent as they are, e.g listPermissions, membershipSettings or customProperties
        $Settings = @{}
    )

    if($PSCmdlet.ShouldProcess($Name, 'Create list')){
        $Body = $Settings + @{ name = $Name; objectTypeId = $ObjectTypeId; processingType = $ProcessingType }
        if($FilterBranch){ $Body.filterBranch = $FilterBranch }
        if($FolderId){ $Body.listFolderId = $FolderId }
        (Invoke-HubSpotRestMethod -Uri 'crm/lists/2026-09' -Method Post -Body $Body).list
    }
}
