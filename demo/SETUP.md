# Démo live S11.5 — Setup

> Démo de secret scanning avec TruffleHog (open source) pour la slide 11.5.
> Référence ADR : DEC-009 v3, DEC-045, DEC-046.

---

## Prérequis machine (à installer ce soir)

TruffleHog n'est pas installé sur la machine de Benoît. Installation officielle :

```bash
# Option 1 — script officiel (recommandée)
curl -sSfL https://raw.githubusercontent.com/trufflesecurity/trufflehog/main/scripts/install.sh \
  | sh -s -- -b /usr/local/bin

# Option 2 — Go (si l'option 1 échoue)
go install github.com/trufflesecurity/trufflehog/v3@latest

# Vérification
trufflehog --version
```

Cible : `trufflehog 3.x.x` ou supérieur.

---

## Préparation des deux repos piégés

Lancer le script :

```bash
cd /home/vev/Documents/03_school/ynov/M1/pilotage_strategie_si/doctolib_iso27001_remediation/demo
bash setup-repos.sh
```

Le script crée :

| Dossier | Scénario | Usage |
|---------|----------|-------|
| `demo-leak-repo/` | Faux token AWS commité 4 commits en arrière, en clair dans `config/aws.yaml` | **Démo principale S11.5** |
| `demo-leak-deep/` | Faux token GCP enfoui dans 5 commits avec un revert intermédiaire et des commits de bruit | **Variante Q&A** (DEC-046) |

Les tokens sont **fictifs et clairement marqués `FAKE_`** pour éviter toute confusion avec de vrais credentials.

---

## Commandes démo (à mémoriser)

### Démo principale (S11.5)

```bash
# Terminal plein écran, police taille 18+
cd demo/demo-leak-repo
trufflehog git file://. --no-update --no-verification
```

Sortie attendue : ligne rouge "Found verified result" (ou similaire) avec :

- type de secret détecté (AWS)
- commit hash + auteur + date
- chemin du fichier + ligne
- valeur du secret tronquée

Durée : 3-5 secondes.

### Variante Q&A (drill-down si question)

```bash
cd demo/demo-leak-deep
trufflehog git file://. --no-update --no-verification --since-commit HEAD~10
```

Démontre la capacité à scanner l'historique profond.

---

## Backup en cas de crash

Si TruffleHog ne s'installe pas, ne tourne pas, ou plante en live :

1. P3 dit : *« vous avez vu sur les screenshots GitGuardian comment l'alerte se présente — on enchaîne »*
2. Saute directement à S12 (Axe 2 CI/CD)
3. Aucune mention du plantage, transition fluide

Les screenshots GitGuardian sur S11 sont la preuve visuelle de remplacement (DEC-045).

---

## Checklist jour J

- [ ] TruffleHog installé et `--version` répond
- [ ] Les deux repos piégés présents et scannables
- [ ] Dry-run effectué la veille (sortie reproductible)
- [ ] Terminal plein écran configuré (police lisible projecteur)
- [ ] Couleurs terminal vérifiées (lisibilité projecteur)
- [ ] P3 a répété la commande et la transition orale
- [ ] Vidéoprojecteur testé (résolution, contraste)
