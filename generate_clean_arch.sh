#!/bin/bash
# This script generates a clean architecture, including a base structure and multiple features.

echo "Génération de l'architecture de base..."

# --- Création de la structure Core ---
# Crée les sous-dossiers de core en une seule commande.
mkdir -p lib/app/core/{di,error,providers,routing,themes/colors,utils}

# Crée les fichiers dans les sous-dossiers de core.
touch lib/app/core/di/service_locator.dart
touch lib/app/core/error/failures.dart
touch lib/app/core/routing/app_router.dart
touch lib/app/core/themes/app_theme.dart
touch lib/app/core/themes/colors/app_color.dart
touch lib/app/core/utils/app_constants.dart
touch lib/app/core/utils/app_extensions.dart

echo "Architecture de base créée."
echo # Add a newline

# --- Feature Generation ---

# Ask for the number of features
read -p "Combien de features souhaitez-vous créer ? " feature_count

# Check if feature_count is a positive number, if not, exit gracefully.
if ! [[ "$feature_count" =~ ^[1-9][0-9]*$ ]]; then
    echo "Aucune feature supplémentaire à créer. Fin du script."
    exit 0
fi

# Loop for each feature
for i in $(seq 1 $feature_count)
do  
  # Ask for the feature name and Generate the feature
  ./generate_feature.sh "$feature_name"
  echo # Add a newline for better readability
done

echo "Toutes les features ont été générées."