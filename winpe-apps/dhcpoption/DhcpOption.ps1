function Step-InstallWinPEAppDhcpOption {
    [CmdletBinding()]
    param (
        [System.String]
        $AppName = 'DhcpOption',
        [System.String]
        $Architecture = $global:BuildMedia.Architecture,
        [System.String]
        $MountPath = $global:BuildMedia.MountPath,
        [System.String]
        $WinPEAppsPath = $($OSDWorkspace.paths.winpe_apps)
    )
    #=================================================
    $Error.Clear()
    Write-Verbose "[$(Get-Date -format G)] [$($MyInvocation.MyCommand)] Start"
    #=================================================
    Write-Verbose "[$(Get-Date -format G)] [$($MyInvocation.MyCommand)] Architecture: $Architecture"
    Write-Verbose "[$(Get-Date -format G)] [$($MyInvocation.MyCommand)] MountPath: $MountPath"
    Write-Verbose "[$(Get-Date -format G)] [$($MyInvocation.MyCommand)] WinPEAppsPath: $WinPEAppsPath"
    #=================================================
    $appcache = Join-Path $WinPEAppsPath 'dhcp-option'
    #=================================================
    # Add DhcpOption.exe
    # https://github.com/okieselbach/Helpers
    # https://oliverkieselbach.com/2018/02/24/use-delivery-optimization-with-dhcp-option-on-pre-windows-10-version-1803/

    $DhcpOptionExe = "$appcache\DhcpOption.exe"
    
    if (-not (Test-Path $DhcpOptionExe)) {
        Write-Host -ForegroundColor DarkGray "[$(Get-Date -format G)] [$($MyInvocation.MyCommand)] DhcpOption: Adding cache content at $appcache"
        if (-not (Test-Path $appcache)) {
            New-Item -Path $appcache -ItemType Directory -Force | Out-Null
        }
        Save-WebFile -SourceUrl 'https://github.com/okieselbach/Helpers/raw/682f22f97319b44f54d8316ba5c89ba51e4302e4/DhcpOption/x64/Release/DhcpOption.exe' -DestinationDirectory $appcache | Out-Null
    }
    
    if (Test-Path $DhcpOptionExe) {
        Write-Host -ForegroundColor DarkGray "[$(Get-Date -format G)] [$($MyInvocation.MyCommand)] DhcpOption: Using cache content at $DhcpOptionExe"
        Copy-Item -Path $DhcpOptionExe -Destination "$MountPath\Windows\System32\DhcpOption.exe" -Force | Out-Null
        
        # Record the installed app
        $global:BuildMedia.InstalledApps += $AppName
    }
    else {
        Write-Host -ForegroundColor DarkGray "[$(Get-Date -format G)] [$($MyInvocation.MyCommand)] DhcpOption: Failed to download DhcpOption.exe"
    }
    #=================================================
    Write-Verbose "[$(Get-Date -format G)] [$($MyInvocation.MyCommand)] End"
    #=================================================
}

Step-InstallWinPEAppDhcpOption
