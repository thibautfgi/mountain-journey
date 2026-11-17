# ================================================================
# Script de Setup Local pour PostgreSQL (Windows)
# Crée les 2 bases de données locales
# ================================================================

Write-Host "🚀 Création des bases de données locales pour Mountain Journey..." -ForegroundColor Green
Write-Host ""

# Configuration
$DB_USER = "postgres"
$DB_PASSWORD = "postgres"  # À adapter selon ta config
$DB_HOST = "localhost"

$AUTH_DB = "mj_auth_db"
$DATA_DB = "mj_data_db"

Write-Host "📊 Les bases de données vont être créées:" -ForegroundColor Cyan
Write-Host "   - $AUTH_DB (Auth Service)"
Write-Host "   - $DATA_DB (Engine Service)"
Write-Host ""

# Vérifier si psql est disponible
try {
    $null = psql --version
} catch {
    Write-Host "❌ ERREUR: psql n'est pas trouvé!" -ForegroundColor Red
    Write-Host "   Assurez-vous que PostgreSQL est installé et psql est dans le PATH"
    exit 1
}

# Créer mj_auth_db
Write-Host "1️⃣ Création de $AUTH_DB..." -ForegroundColor Yellow
$env:PGPASSWORD = $DB_PASSWORD
psql -U $DB_USER -h $DB_HOST -c "CREATE DATABASE $AUTH_DB;" 2>$null

# Initialiser mj_auth_db
Write-Host "   → Initialisation du schéma..." -ForegroundColor Gray
psql -U $DB_USER -h $DB_HOST -d $AUTH_DB -f "./mj-auth/src/main/resources/init-auth.sql" 2>$null

# Créer mj_data_db
Write-Host ""
Write-Host "2️⃣ Création de $DATA_DB..." -ForegroundColor Yellow
psql -U $DB_USER -h $DB_HOST -c "CREATE DATABASE $DATA_DB;" 2>$null

# Initialiser mj_data_db
Write-Host "   → Initialisation du schéma..." -ForegroundColor Gray
psql -U $DB_USER -h $DB_HOST -d $DATA_DB -f "./mj-moteur/src/main/resources/init-moteur.sql" 2>$null

[Environment]::SetEnvironmentVariable("PGPASSWORD", "", "Process")

Write-Host ""
Write-Host "✅ Bases de données créées et initialisées!" -ForegroundColor Green
Write-Host ""
Write-Host "📝 Résumé:" -ForegroundColor Cyan
Write-Host "   Host: $DB_HOST"
Write-Host "   User: $DB_USER"
Write-Host "   Auth DB: $AUTH_DB"
Write-Host "   Data DB: $DATA_DB"
Write-Host ""
Write-Host "🔗 Connection strings:" -ForegroundColor Magenta
Write-Host "   Auth: jdbc:postgresql://$($DB_HOST):5432/$AUTH_DB"
Write-Host "   Data: jdbc:postgresql://$($DB_HOST):5432/$DATA_DB"
Write-Host ""
Write-Host "💡 Prochaines étapes:" -ForegroundColor Blue
Write-Host "   1. Vérifier que tes fichiers application.properties pointent vers les bonnes BDD"
Write-Host "   2. Lancer: npm run start"
Write-Host ""
