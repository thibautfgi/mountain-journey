#!/bin/bash
# ================================================================
# Script de Setup Local pour PostgreSQL
# Crée les 2 bases de données locales
# ================================================================

echo "🚀 Création des bases de données locales pour Mountain Journey..."
echo ""

# Configuration
DB_USER="postgres"
DB_PASSWORD="postgres"
DB_HOST="localhost"

AUTH_DB="mj_auth_db"
DATA_DB="mj_data_db"

echo "📊 Les bases de données vont être créées:"
echo "   - ${AUTH_DB} (Auth Service)"
echo "   - ${DATA_DB} (Engine Service)"
echo ""

# Créer mj_auth_db
echo "1️⃣ Création de ${AUTH_DB}..."
psql -U $DB_USER -h $DB_HOST -c "CREATE DATABASE ${AUTH_DB};"

# Initialiser mj_auth_db
echo "   → Initialisation du schéma..."
psql -U $DB_USER -h $DB_HOST -d ${AUTH_DB} -f ./mj-auth/src/main/resources/init-auth.sql

# Créer mj_data_db
echo ""
echo "2️⃣ Création de ${DATA_DB}..."
psql -U $DB_USER -h $DB_HOST -c "CREATE DATABASE ${DATA_DB};"

# Initialiser mj_data_db
echo "   → Initialisation du schéma..."
psql -U $DB_USER -h $DB_HOST -d ${DATA_DB} -f ./mj-moteur/src/main/resources/init-moteur.sql

echo ""
echo "✅ Bases de données créées et initialisées!"
echo ""
echo "📝 Résumé:"
echo "   Host: ${DB_HOST}"
echo "   User: ${DB_USER}"
echo "   Auth DB: ${AUTH_DB}"
echo "   Data DB: ${DATA_DB}"
echo ""
echo "🔗 Connection strings:"
echo "   Auth: jdbc:postgresql://${DB_HOST}:5432/${AUTH_DB}"
echo "   Data: jdbc:postgresql://${DB_HOST}:5432/${DATA_DB}"
echo ""
