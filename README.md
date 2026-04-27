# Chocolatey Packages

A collection of Chocolatey packages for Windows software distribution.

## Current Packages

### [glogg](glogg/)

A multi-platform GUI for searching and analyzing log files.

### [gnumeric](gnumeric/)

A powerful and easy-to-use spreadsheet application.

### [nettime](nettime/)

A network time synchronization utility for keeping system time accurate.

### [perfectxl-compare](perfectxl-compare/)

A tool for comparing and analyzing Excel workbooks.

## Package Structure

Each package follows the standard Chocolatey structure:

```text
package-name/
├── nupkg/
│   ├── package-name.nuspec
│   ├── tools/
│   │   ├── chocolateyInstall.ps1
│   │   └── chocolateyUninstall.ps1
│   └── [optional files/directories]
└── [other files]
```

## Creating Chocolatey Packages

### Prerequisites

- Chocolatey CLI installed (`choco`)
- Understanding of the software you're packaging
- Legal right to distribute the software

### Quick Start

1. **Generate a new package template:**

   ```pwsh
   choco new package-name
   ```

2. **Create the nuspec file** (`package-name.nuspec`):
   - Contains metadata: package ID, version, author, description, dependencies
   - Required XML declaration: `<?xml version="1.0" encoding="utf-8"?>`
   - Use UTF-8 encoding with BOM for all files

3. **Create installation scripts** in the `tools/` directory:
   - `chocolateyInstall.ps1`: Handles package installation
   - `chocolateyUninstall.ps1`: Handles package removal
   - Optional: `chocolateyBeforeModify.ps1` for pre-upgrade/uninstall tasks

### Key Guidelines

**Before Publishing:**

- Do not package illegal software or software you don't have rights to distribute
- Do not include software that comes with bundled malware/adware
- Do not package software that's already on chocolatey.org (unless you're improving it)
- Package should be publicly relevant and useful
- Use simple, lowercase package names

**Nuspec Considerations:**

- Use UTF-8 encoding with BOM for PowerShell scripts
- Include clear package description (not just the name)
- Specify dependencies if the package requires other packages
- Use semantic versioning (e.g., 1.0.0)
- Use the official application name for the title

**Installation:**

- Maintain compatibility with PowerShell v2 where possible
- Include checksum validation for downloaded files
- Use silent install parameters when available
- Handle existing services/processes appropriately (stop them before installing)
- Support installation on specific Windows versions only if needed

**Character Encoding:**

- PowerShell scripts require UTF-8 with BOM
- Nuspec files should use UTF-8 with UTF-8 declaration
- Recommended editors: Visual Studio Code, Notepad++, Geany

### Example: chocolateyInstall.ps1

```pwsh
$ErrorActionPreference = 'Stop';

$packageArgs = @{
  packageName   = 'mypackage'
  unzipLocation = "$(Split-Path -parent $MyInvocation.MyCommand.Definition)"
  fileType      = 'exe'
  url           = 'https://example.com/mypackage-setup.exe'
  softwareName  = 'My Package'
  checksum      = 'CHECKSUMHERE'
  checksumType  = 'md5'
  silentArgs    = '/silent'
  validExitCodes= @(0)
}

Install-ChocolateyPackage @packageArgs
```

### Calculating Checksums

Use PowerShell to calculate file checksums:

```pwsh
(Get-FileHash -Path "path\to\file.exe" -Algorithm MD5).Hash
(Get-FileHash -Path "path\to\file.exe" -Algorithm SHA256).Hash
```

## Building and Testing

### Build the Package

Navigate to the directory containing the nuspec file and run:

```pwsh
choco pack
```

This creates a `.nupkg` file (NuGet package) in the current directory.

### Test Installation Locally

```pwsh
choco install package-name --debug --verbose --source '.'
```

For subsequent tests after making changes:

```pwsh
choco install package-name --force --debug --verbose --source '.'
```

**Testing Tips:**

- Always test in a VM, not your main machine
- Test both install and uninstall scenarios
- For packages with dependencies, ensure all dependencies are in the source
- Verify exit codes are correct
- Check that all files are in the correct locations after installation

### Environment Variables

When testing in elevated command shells, be aware that some environment variables may differ from the current user. Affected variables: `APPDATA`, `LOCALAPPDATA`, `TEMP`, `TMP`, `USERNAME`, `USERPROFILE`.

## Publishing Packages

### Set Up API Key

For the Chocolatey Community Repository:

```pwsh
choco apikey add --source "https://push.chocolatey.org/" --key "YOUR_API_KEY_HERE"
```

### Push Your Package

```pwsh
choco push package-name.nupkg --source "https://push.chocolatey.org/"
```

Or if you've set a default push source:

```pwsh
choco config set --name defaultPushSource --value https://push.chocolatey.org/
choco push package-name.nupkg
```

### Package Approval

After pushing to the community repository:

1. Package enters moderation queue
2. Reviewers check for compliance with guidelines
3. Once approved, package is available on community.chocolatey.org
4. Packages typically take 1-2 days for approval

## Version Update Workflow

When updating an existing package to a new version:

1. Update version in `.nuspec` file
2. Update checksums in `chocolateyInstall.ps1`
3. Update download URL if changed
4. Update changelog/release notes in nuspec
5. Rebuild: `choco pack`
6. Test: `choco install package-name --force --debug --verbose --source '.'`
7. Push: `choco push package-name.nupkg`

### Package Fix Version Notation

If you need to fix a package but not the software version, use date-based notation:

```text
Original: 1.0.0
First fix: 1.0.0.20260427
```

## Useful Resources

- [Official Chocolatey Documentation](https://docs.chocolatey.org/)
- [Create Packages Guide](https://docs.chocolatey.org/en-us/create/create-packages/)
- [PowerShell Functions Reference](https://docs.chocolatey.org/en-us/create/functions/)
- [Chocolatey Community Repository](https://community.chocolatey.org/packages)

## Maintenance Notes

- Keep package descriptions accurate
- Update packages when new versions are released
- Monitor for broken installations and fix checksums if needed
- Respond to user reports and issues
- Consider creating automatic packages for frequently updated software
