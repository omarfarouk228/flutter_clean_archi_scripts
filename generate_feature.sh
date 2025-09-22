#!/bin/bash

# Script pour générer la structure d'une feature en Clean Architecture.

# Demande le nom de la feature
read -p "Entrez le nom de la feature (ex: home, profile): " FEATURE_NAME

# Vérifie si le nom de la feature est vide
if [ -z "$FEATURE_NAME" ]; then
  echo "Le nom de la feature ne peut pas être vide."
  exit 1
fi

echo "Génération de la structure de la feature pour '$FEATURE_NAME'..."

# --- Création de la structure de la feature ---
mkdir -p lib/app/features/$FEATURE_NAME/data/{datasources,models,repositories}
mkdir -p lib/app/features/$FEATURE_NAME/domain/{entities,repositories,usecases}
mkdir -p lib/app/features/$FEATURE_NAME/presentation/{providers,pages,widgets}

# --- Ajout de fichiers .gitkeep pour conserver les dossiers vides dans Git ---
find lib/app/features/$FEATURE_NAME -type d -empty -exec touch {}/.gitkeep \;

echo "Structure de la feature '$FEATURE_NAME' créée avec succès dans lib/app/features/"
echo "Pour exécuter ce script, utilisez la commande : bash generate_feature.sh"
