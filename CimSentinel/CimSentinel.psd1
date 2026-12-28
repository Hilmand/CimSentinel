@{
    RootModule = 'CimSentinel.psm1'
    ModuleVersion = '1.0.0.0'
    GUID = 'f347ef1c-d752-4d07-bf68-3197c0aa661a'
    Author = 'Hilmand and contributors'
    Copyright = 'BSD 3-Clause'
    Description = 'CimSentinel is a PowerShell CIM/WMI toolkit for agentless Windows incident response, threat hunting, and forensic collection at scale.'
    PowerShellVersion = '5.1'
    CompatiblePSEditions = @('Desktop', 'Core')
    FunctionsToExport = @(
        'Get-CSRegistryKey',
        'Get-CSRegistryValue',
        'Get-CSMountedVolumeDriveLetter',
        'Get-CSDirectoryListing',
        'Get-CSEventLog',
        'Get-CSEventLogEntry',
        'Get-CSService',
        'Get-CSProcess',
        'Get-CSEnvironmentVariable',
        'Get-CSRegistryAutoStart',
        'Get-CSScheduledTaskFile',
        'Get-CSTempFile',
        'Get-CSLowILPathFile',
        'Get-CSShellFolderPath',
        'Get-CSStartMenuEntry',
        'Get-CSTypedURL',
        'Get-CSWmiPersistence',
        'Get-CSWmiNamespace',
        'Get-CSServicePermission',
        'Get-CSEventLogPermission',
        'Get-CSAVInfo',
        'Get-CSProxyConfig',
        'Get-CSNetworkProfile',
        'Get-CSInstalledAppCompatShimDatabase',
        'Get-CSAppCompatCache',
        'Get-CSUserAssist',
        'Get-CSBitlockerKeyProtector',
        'Get-CSDeviceGuardStatus',
        'Get-CSTrustProvider',
        'Get-CSSubjectInterfacePackage'
    )
    PrivateData = @{
        PSData = @{
            Tags = @('security', 'DFIR', 'incident-response', 'threat-hunting', 'CIM', 'WMI')
            LicenseUri = 'https://opensource.org/license/bsd-3-clause'
            ProjectUri = 'https://github.com/Hilmand/CimSentinel'
            ReleaseNotes = 'Initial CimSentinel modernization: refreshed branding and documentation, PowerShell 5.1/Core metadata, GitHub Actions CI, and compatibility-preserving packaging.'
        }
    }
}
