# Builds both images and pushes them to ECR. Usage: .\scripts\build_and_push.ps1
param([string]$Tag = "v1", [string]$Region = "ap-south-1")
$ErrorActionPreference = "Stop"
$Project = "tf-part3"
$Root = Split-Path -Parent $PSScriptRoot

function Check { if ($LASTEXITCODE -ne 0) { throw "Command failed, see the output above." } }

$Account = aws sts get-caller-identity --query Account --output text; Check
$Registry = "$Account.dkr.ecr.$Region.amazonaws.com"

# cmd /c keeps the password intact; Windows PowerShell can alter piped text.
cmd /c "aws ecr get-login-password --region $Region | docker login --username AWS --password-stdin $Registry"; Check

foreach ($app in "backend", "frontend") {
    $image = "$Registry/$Project-${app}:$Tag"
    docker build --platform linux/amd64 -t $image "$Root/app/$app"; Check
    docker push $image; Check
}
