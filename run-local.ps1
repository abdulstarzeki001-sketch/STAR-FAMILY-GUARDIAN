$ErrorActionPreference = 'Stop'
Set-Location $PSScriptRoot
$Major = [int]((node --version).TrimStart('v').Split('.')[0])
if ($Major -lt 22) { throw 'Node.js 22 or newer is required.' }
if (-not (Test-Path '.env')) {
  Copy-Item '.env.example' '.env'
  Write-Host 'Created .env. Run: npm run setup -- "a-strong-unique-password-of-14-or-more-characters" and place the generated values into .env.'
  exit 1
}
npm start
