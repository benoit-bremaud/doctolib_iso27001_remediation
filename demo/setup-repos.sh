#!/usr/bin/env bash
# Setup des repos piégés pour la démo S11.5
# Réf : DEC-009 v3, DEC-045, DEC-046
set -euo pipefail

DEMO_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
cd "$DEMO_DIR"

# Marqueurs FAKE_ explicites pour éviter toute confusion avec de vrais secrets
FAKE_AWS_KEY="AKIAFAKEDOCTOLIBDEMO"
FAKE_AWS_SECRET="FAKE_wJalrXUtnFEMIK7MDENGbPxRfiCYEXAMPLEKEY"
FAKE_GCP_KEY='FAKE_AIzaSyA1B2C3D4E5F6G7H8I9J0KaLbMcNdOePfQg'

build_repo_aws() {
  local repo="demo-leak-repo"
  rm -rf "$repo"
  mkdir -p "$repo/config"
  cd "$repo"

  git init -q -b main
  git config user.email "demo@cabinet-conseil.local"
  git config user.name "Cabinet Conseil Demo"

  echo "# Doctolib API Service" > README.md
  cat > config/app.yaml <<'EOF'
service:
  name: doctolib-api
  port: 8080
EOF
  git add . && git commit -q -m "chore: initial scaffolding for doctolib-api service"

  echo "node_modules/" > .gitignore
  cat > app.js <<'EOF'
const express = require('express');
const app = express();
app.get('/health', (req, res) => res.json({status: 'ok'}));
app.listen(8080);
EOF
  git add . && git commit -q -m "feat(api): add health endpoint"

  cat > tests/health.test.js <<'EOF' 2>/dev/null || mkdir -p tests && cat > tests/health.test.js <<'EOF'
test('health returns ok', () => { expect(true).toBe(true); });
EOF
  git add . && git commit -q -m "test(api): add health endpoint smoke test"

  # Le commit piégé : token AWS en clair dans la config
  cat > config/aws.yaml <<EOF
aws:
  region: eu-west-3
  access_key_id: ${FAKE_AWS_KEY}
  secret_access_key: ${FAKE_AWS_SECRET}
  bucket: doctolib-medical-records-prod
EOF
  git add config/aws.yaml && git commit -q -m "chore(infra): add aws prod credentials for s3 access"

  echo "DATABASE_URL=postgres://localhost/doctolib" > .env.example
  git add .env.example && git commit -q -m "docs: add env example file"

  cd "$DEMO_DIR"
  echo "  ✓ $repo prêt (5 commits, token AWS au commit 4/5)"
}

build_repo_gcp() {
  local repo="demo-leak-deep"
  rm -rf "$repo"
  mkdir -p "$repo/src"
  cd "$repo"

  git init -q -b main
  git config user.email "demo@cabinet-conseil.local"
  git config user.name "Cabinet Conseil Demo"

  echo "# Doctolib Search Service" > README.md
  git add . && git commit -q -m "chore: initial commit for search service"

  cat > src/index.py <<'EOF'
def search(query):
    return []
EOF
  git add . && git commit -q -m "feat(search): add search stub"

  # Commit piégé enfoui (n°3)
  cat > src/gcp_client.py <<EOF
GCP_API_KEY = "${FAKE_GCP_KEY}"

def get_geocoding(address):
    return f"https://maps.googleapis.com/api/geocode?key={GCP_API_KEY}"
EOF
  git add src/gcp_client.py && git commit -q -m "feat(geocoding): wire google maps geocoding api"

  # Faux revert qui ne supprime pas vraiment le secret de l'historique
  cat > src/gcp_client.py <<'EOF'
import os
GCP_API_KEY = os.environ.get("GCP_API_KEY", "")

def get_geocoding(address):
    return f"https://maps.googleapis.com/api/geocode?key={GCP_API_KEY}"
EOF
  git add src/gcp_client.py && git commit -q -m "fix(security): move gcp api key to env variable"

  # Commits de bruit
  for i in 1 2 3 4 5; do
    echo "// patch $i" >> src/index.py
    git add . && git commit -q -m "chore: misc cleanup #$i"
  done

  cd "$DEMO_DIR"
  echo "  ✓ $repo prêt (8 commits, token GCP enfoui au commit 3, faux revert au 4)"
}

echo "=== Setup démo S11.5 ==="
echo
build_repo_aws
build_repo_gcp
echo
echo "Repos prêts. Test recommandé :"
echo "  trufflehog git file://./demo-leak-repo --no-update --no-verification"
echo "  trufflehog git file://./demo-leak-deep --no-update --no-verification"
