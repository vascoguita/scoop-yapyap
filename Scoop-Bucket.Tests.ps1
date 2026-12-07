# Scoop's own bucket tests, from the Scoop checkout CI points SCOOP_HOME at:
# file style everywhere, and each changed manifest against Scoop's schema.
. "$env:SCOOP_HOME\test\Import-Bucket-Tests.ps1" -BucketPath $PSScriptRoot
