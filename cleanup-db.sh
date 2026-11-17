#!/bin/bash
# ================================================================
# Script de Cleanup - Supprime les BDD de migration
# À utiliser si tu veux revenir en arrière
# ================================================================

echo "⚠️  Attention: Ce script va SUPPRIMER les bases de données!"
echo "   - mj_auth_db"
echo "   - mj_data_db"
echo ""
read -p "Es-tu sûr ? (oui/non): " confirmation

if [ "$confirmation" != "oui" ]; then
    echo "Annulation."
    exit 0
fi

echo ""
echo "🗑️ Suppression des bases de données..."

# Configuration
DB_USER="postgres"
DB_HOST="localhost"

AUTH_DB="mj_auth_db"
DATA_DB="mj_data_db"

# Terminer les connexions actives et supprimer
psql -U $DB_USER -h $DB_HOST -c "SELECT pg_terminate_backend(pg_stat_activity.pid) FROM pg_stat_activity WHERE pg_stat_activity.datname = '${AUTH_DB}' AND pid <> pg_backend_pid();"
psql -U $DB_USER -h $DB_HOST -c "DROP DATABASE IF EXISTS ${AUTH_DB};"

psql -U $DB_USER -h $DB_HOST -c "SELECT pg_terminate_backend(pg_stat_activity.pid) FROM pg_stat_activity WHERE pg_stat_activity.datname = '${DATA_DB}' AND pid <> pg_backend_pid();"
psql -U $DB_USER -h $DB_HOST -c "DROP DATABASE IF EXISTS ${DATA_DB};"

echo "✅ Bases de données supprimées."
echo ""
echo "💡 Pour revenir à l'ancienne configuration:"
echo "   1. Faire un git revert des changements"
echo "   2. Recréer la BDD mountain_journey"
