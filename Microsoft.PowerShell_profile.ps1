# Source - https://stackoverflow.com/a/1995576
# Posted by Raoul Supercopter
# Retrieved 2026-03-13, License - CC BY-SA 2.5


# Source - https://stackoverflow.com/a/1995576
# Posted by Raoul Supercopter
# Retrieved 2026-03-13, License - CC BY-SA 2.5

#
# useful agregate
#
function count
{
    BEGIN { $x = 0 }
    PROCESS { $x += 1 }
    END { $x }
}

function product
{
    BEGIN { $x = 1 }
    PROCESS { $x *= $_ }
    END { $x }
}

function sum
{
    BEGIN { $x = 0 }
    PROCESS { $x += $_ }
    END { $x }
}

function average
{
    BEGIN { $max = 0; $curr = 0 }
    PROCESS { $max += $_; $curr += 1 }
    END { $max / $curr }
}

# LS.MSH 
# Colorized LS function replacement 
# /\/\o\/\/ 2006 
# http://mow001.blogspot.com 
function LL
{
    param ($dir = ".", $all = $false) 

    $origFg = $host.ui.rawui.foregroundColor 
    if ( $all ) { $toList = ls -force $dir }
    else { $toList = ls $dir }

    foreach ($Item in $toList)  
    { 
        Switch ($Item.Extension)  
        { 
            ".Exe" {$host.ui.rawui.foregroundColor = "Yellow"} 
            ".cmd" {$host.ui.rawui.foregroundColor = "Red"} 
            ".msh" {$host.ui.rawui.foregroundColor = "Red"} 
            ".vbs" {$host.ui.rawui.foregroundColor = "Red"} 
            Default {$host.ui.rawui.foregroundColor = $origFg} 
        } 
        if ($item.Mode.StartsWith("d")) {$host.ui.rawui.foregroundColor = "Green"}
        $item 
    }  
    $host.ui.rawui.foregroundColor = $origFg 
}

function lla
{
    param ( $dir=".")
    ll $dir $true
}

function la { ls -force }

# Source - https://stackoverflow.com/a/1995576
# Posted by Raoul Supercopter
# Retrieved 2026-03-13, License - CC BY-SA 2.5

# behave like a grep command
# but work on objects, used
# to be still be allowed to use grep
filter match( $reg )
{
    if ($_.tostring() -match $reg)
        { $_ }
}

# behave like a grep -v command
# but work on objects
filter exclude( $reg )
{
    if (-not ($_.tostring() -match $reg))
        { $_ }
}

# behave like match but use only -like
filter like( $glob )
{
    if ($_.toString() -like $glob)
        { $_ }
}

filter unlike( $glob )
{
    if (-not ($_.tostring() -like $glob))
        { $_ }
}


function Get-AllHistory {
    Get-Content (Get-PSReadLineOption).HistorySavePath
}
Set-Alias -Name history -Value Get-AllHistory 

function Search-History {
    Param([string]$Pattern)
    Get-Content (Get-PSReadLineOption).HistorySavePath | Select-String -Pattern $Pattern
}   

function Invoke-HistorySearch {
    param([string]$Command)
    $history = Get-Content (Get-PSReadLineOption).HistorySavePath
    $match = $history | Where-Object { $_ -like "$Command*" } | Select-Object -Last 1
    if ($match) {
        Invoke-Expression $match
    } else {
        Write-Warning "No command in history starting with '$Command'"
    }
}
Set-Alias -Name '!' -Value Invoke-HistorySearch   

# Source - https://stackoverflow.com/a/1995576
# Posted by Raoul Supercopter
# Retrieved 2026-03-13, License - CC BY-SA 2.5

function Get-Time { return $(get-date | foreach { $_.ToLongTimeString() } ) }
function prompt
{
    # Write the time 
    write-host "[" -noNewLine
    write-host $(Get-Time) -foreground yellow -noNewLine
    write-host "] " -noNewLine
    # Write the path
    write-host $($(Get-Location).Path.replace($home,"~").replace("\","/")) -foreground green -noNewLine
    write-host $(if ($nestedpromptlevel -ge 1) { '>>' }) -noNewLine
    return "> "
}

# Source - https://stackoverflow.com/a/146937
# Posted by halr9000, modified by community. See post 'Timeline' for change history
# Retrieved 2026-03-13, License - CC BY-SA 2.5
New-PSDrive -Name "scripts" -PSProvider FileSystem -Root "C:\Users\Vikas Deolaliker\OneDrive\Documents\PowerShell\Scripts"
### ---------------------------------------------------------------------------
### Load function / filter definition library
### ---------------------------------------------------------------------------

    Get-ChildItem scripts:\lib-*.ps1 | % { 
      . $_
      write-host "Loading library file:`t$($_.name)"
    }


###############################################################################
# Exposes the environment vars in a batch and sets them in this PS session
###############################################################################
function Get-Batchfile($file) 
{
    $theCmd = "`"$file`" & set" 
    cmd /c $theCmd | Foreach-Object {
        $thePath, $theValue = $_.split('=')
        Set-Item -path env:$thePath -value $theValue
    }
}


###############################################################################
# Sets the VS variables for this PS session to use
###############################################################################
function VsVars32($version = "9.0")
{
    $theKey = "HKLM:SOFTWARE\Microsoft\VisualStudio\" + $version
    $theVsKey = get-ItemProperty $theKey
    $theVsInstallPath = [System.IO.Path]::GetDirectoryName($theVsKey.InstallDir)
    $theVsToolsDir = [System.IO.Path]::GetDirectoryName($theVsInstallPath)
    $theVsToolsDir = [System.IO.Path]::Combine($theVsToolsDir, "Tools")
    $theBatchFile = [System.IO.Path]::Combine($theVsToolsDir, "vsvars32.bat")
    Get-Batchfile $theBatchFile
    [System.Console]::Title = "Visual Studio " + $version + " Windows Powershell"
}

# Source - https://stackoverflow.com/a/394187
# Posted by Jay Bazuzi
# Retrieved 2026-03-13, License - CC BY-SA 2.5

$width = ($Host.UI.RawUI.WindowSize.Width - 2 - $(Get-Location).ToString().Length)
$hr = New-Object System.String @('-',$width)
Write-Host -ForegroundColor Red $(Get-Location) $hr

###
#C:\Users\Vikas Deolaliker\OneDrive\Documents\PowerShell\Microsoft.PowerShell_profile.ps1
#C:\Users\Vikas Deolaliker\OneDrive\Documents\PowerShell\Microsoft.PowerShell_profile.ps1
$env:POSH_THEMES_PATH = "$env:LOCALAPPDATA\Programs\oh-my-posh\themes"   

oh-my-posh init pwsh --config "$env:POSH_THEMES_PATH\jandedobbeleer.omp.json" | Invoke-Expression   


#####
Aliases
#####
New-Alias -Name vi -Value 'C:\tools\vim\vim92\vim.exe'
Set-PSReadLineOption -EditMode vi -BellStyle None 


###
History
###
Set-PSReadLineOption -HistorySaveStyle SaveAtExit  
Get-Content (Get-PSReadLineOption).HistorySavePath | Select-String -Pattern "command"    
