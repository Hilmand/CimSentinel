# CimSentinel

> **Agentless Windows telemetry for incident response and threat hunting.**

[![CI](https://github.com/Hilmand/CimSentinel/actions/workflows/ci.yml/badge.svg)](https://github.com/Hilmand/CimSentinel/actions/workflows/ci.yml)
[![PowerShell](https://img.shields.io/badge/PowerShell-5.1%2B%20%7C%207.x-5391FE?logo=powershell&logoColor=white)](https://learn.microsoft.com/powershell/)
[![License](https://img.shields.io/badge/license-BSD--3--Clause-0B7285.svg)](LICENSE)

CimSentinel is a PowerShell module for collecting Windows forensic and security telemetry over CIM/WMI. It is designed for responders and threat hunters who need repeatable, low-footprint queries across multiple hosts without deploying a resident agent or copying collection binaries to endpoints.

The project is a modernized continuation of the original CimSweep module. The established `Get-CS*` command names and `CimSweep.*` output type names remain available so existing collection scripts can continue to work while the project moves forward under the CimSentinel brand.

## What it can collect

- Registry keys and values, including recursive and ACL-aware queries
- Files, directories, mounted volumes, and targeted file metadata
- Windows event logs and filtered event-log entries
- Services, drivers, processes, environment variables, and security descriptors
- Persistence and artifact locations such as autoruns, scheduled-task files, WMI subscriptions, UserAssist, typed URLs, and shell folders
- Security posture signals including antivirus, BitLocker protectors, Device Guard, proxy configuration, network profiles, and trust components

## Why CIM/WMI

CIM sessions use the built-in Windows management plane and support WSMan, with DCOM available where legacy systems require it. A responder can establish a session once and pass it to multiple commands, making collection easier to scale while keeping the module read-only by design.

## Requirements

### Analyst workstation

- Windows PowerShell 5.1 or PowerShell 7.x
- An account with the permissions required by the target queries; remote CIM operations commonly require local administrator rights
- PowerShell remoting/WinRM enabled when using WSMan, or firewall and DCOM access when using the DCOM protocol

### Target hosts

- Windows hosts with the Windows Management Instrumentation service available
- Network and host firewall rules that permit the selected CIM transport
- WinRM enabled for WSMan sessions; use DCOM sessions for environments where WSMan is unavailable

> Test connectivity and permissions in your own environment before a large collection. CimSentinel does not bypass authentication, authorization, endpoint protection, or network controls.

## Install from a local clone

```powershell
Import-Module ./CimSentinel/CimSentinel.psd1 -Force
Get-Command -Module CimSentinel
```

For a system-wide installation, copy the `CimSentinel` module directory into one of the paths returned by `$env:PSModulePath`, then import it by name:

```powershell
Import-Module CimSentinel
```

## Quick start

```powershell
$session = New-CimSession -ComputerName @('workstation-01', 'workstation-02')

# Check connectivity before collecting.
$session | ForEach-Object { Test-WSMan -ComputerName $_.ComputerName }

# Collect high-value, read-only signals.
Get-CSProcess -CimSession $session
Get-CSService -State Running -CimSession $session
Get-CSEventLogEntry -LogName System -EntryType Error -CimSession $session
Get-CSRegistryAutoStart -CimSession $session

Remove-CimSession $session
```

Every exported function supports `-CimSession` and includes comment-based help:

```powershell
Get-Help Get-CSRegistryValue -Full
Get-Help Get-CSWmiPersistence -Examples
```

## Compatibility and safety

CimSentinel is intentionally read-only: its exported commands are `Get-*` queries and should not change target system state. Collection results can contain sensitive host, user, registry, and security information. Store them securely, follow your organization’s authorization procedures, and avoid collecting from systems without explicit permission.

The legacy `Get-CS*` naming is retained to reduce migration risk. New functions should continue using the `CS` noun prefix until a future major release defines a formal command migration plan.

## Development

The repository uses Pester tests and PSScriptAnalyzer through GitHub Actions. On a Windows PowerShell or PowerShell 7 development host:

```powershell
Install-Module Pester -Scope CurrentUser -Force
Install-Module PSScriptAnalyzer -Scope CurrentUser -Force
Invoke-Pester ./CimSentinel/Tests
Invoke-ScriptAnalyzer -Path . -Recurse -ExcludeRule PSShouldProcess
```

When adding a function, include an `OutputType` attribute, complete comment-based help, a `-CimSession` parameter, at least one example, and a Pester test where practical. Prefer server-side CIM filters and avoid hard-coded Windows paths.

## Project identity

**Name:** CimSentinel  
**Tagline:** Agentless Windows telemetry for incident response and threat hunting  
**Visual direction:** deep navy foundation, cyan telemetry accents, and restrained amber attention states. The project is terminal-first rather than graphical; the refreshed visual system is expressed through the repository, badges, documentation hierarchy, and progress output.

## License

BSD 3-Clause. See [LICENSE](LICENSE).
