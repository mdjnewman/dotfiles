# Installs the Git-related dotfiles on native Windows. Elsewhere (including WSL),
# use bootstrap.sh, which installs everything.

param([switch] $Force)

$ErrorActionPreference = 'Stop'

$files = '.gitconfig', '.gitconfig-github', '.gitignore', '.ssh/allowed_signers'

if (-not (Test-Path "$HOME/.gitconfig-local")) {
	throw "Create $HOME\.gitconfig-local first. See the end of .gitconfig for what goes in it."
}

git -C $PSScriptRoot pull origin main
if ($LASTEXITCODE -ne 0) { throw 'git pull failed; nothing was installed.' }

if (-not $Force) {
	$reply = Read-Host 'This may overwrite existing files in your home directory. Are you sure? (y/n)'
	if ($reply -ne 'y') { return }
}

New-Item -ItemType Directory -Force "$HOME/.ssh" | Out-Null
foreach ($file in $files) {
	Copy-Item -Force "$PSScriptRoot/$file" "$HOME/$file"
	Write-Host $file
}
