$timestamp = Get-Date -Format "yyyyMMdd_HHmmss"
$backupFile = "backup_$timestamp.sql"
$user = if ($env:POSTGRES_USER) { $env:POSTGRES_USER } else { "oms_user" }
$db = if ($env:POSTGRES_DB) { $env:POSTGRES_DB } else { "oms_tasks" }
$dbHost = if ($env:POSTGRES_HOST) { $env:POSTGRES_HOST } else { "localhost" }

pg_dump -U $user -h $dbHost $db | Out-File -FilePath $backupFile -Encoding utf8
Write-Host "Backup written to $backupFile"
