# Synthèse projet — Pilotage SI Doctolib

> Document vivant. Mis à jour à chaque vague de brainstorm.
> Dernière mise à jour : 2026-05-03

---

## 🎯 Sujet retenu

**« Pilotage SI de crise : remédiation et reconquête ISO 27001 chez Doctolib »**

### Phrase pivot (à connaître par cœur)

> Nous sommes un cabinet de conseil. Doctolib vient de perdre sa certification ISO 27001 après qu'un pentest a révélé des tokens de production sur le dark web. Nous présentons aujourd'hui au COMEX Doctolib notre stratégie de pilotage SI pour (1) sortir de la crise, (2) reconquérir la certification, (3) installer une gouvernance durable. Le tableau de bord stratégique que nous avons conçu est l'épine dorsale de ce dispositif.

---

## 📐 Cadre

| Paramètre | Valeur |
|---|---|
| Entreprise fictive | Doctolib (santé, données HDS) |
| Posture narrative | Cabinet conseil DSI/cybersécurité en avant-vente |
| Public cible fictif | COMEX Doctolib (DG, DSI, RSSI, DAF, DPO) |
| Périmètre SI | Chaîne CI/CD + production + sécurité |
| Référentiels obligatoires | ISO 27001, HDS, RGPD, ITIL |
| Méthodes du cours mentionnées | PDCA, CQQCOQP, ISO/IEC 27005, EBIOS / MEHARI, méthode 6 étapes du tableau de bord (p.54-55), 10 commandements (p.88), devise EFFICACITÉ–SIMPLICITÉ–PERFORMANCE (p.89), OPEX/CAPEX (p.86), ITIL (p.46-47) |
| Niveau technique | Technique mais accessible + démo très technique |
| Élément déclencheur | Pentest annuel ISO 27001 → tokens prod découverts sur dark web |
| Structure storytelling | 3 actes (Avant / Pendant / Après crise) |
| Hook ouverture | Mise en situation : « 8h du matin, la DSI Doctolib reçoit ce mail... » |

---

## 🏗️ Stratégie : 5 axes de remédiation

| # | Axe | Livrable phare |
|---|---|---|
| 1 | **Sécurité & gestion des risques** | Playbook incident « fuite de secrets » + rotation automatique des secrets (Vault) |
| 2 | **Industrialisation CI/CD** | Pipelines GitHub Actions avec secret scanning + SAST + DAST + quality gate bloquant |
| 3 | **Conformité réglementaire** | Plan de mise en conformité ISO 27001 + dossier HDS + registre RGPD |
| 4 | **Gouvernance & valeur SI** | Tableau de bord stratégique DSI (artefact central) + comité pilotage mensuel |
| 5 | **Compétences & culture sécurité** | Programme de formation cybersécurité 100% équipe + campagne phishing simulé |

### Roadmap : 3 vagues temporelles

| Vague | Horizon | Objectif | Axes principaux |
|---|---|---|---|
| 🚨 **Vague 1 — Urgence** | J0 → J+30 | Sécuriser, contenir, communiquer | Axe 1 (Sécurité) prioritaire |
| ⚙️ **Vague 2 — Court terme** | J+30 → J+90 | Industrialiser, automatiser, prouver | Axes 2 (CI/CD) + 3 (Conformité) |
| 🏛️ **Vague 3 — Long terme** | J+90 → J+365 | Pérenniser, certifier, transformer | Axes 4 (Gouvernance) + 5 (Compétences) |

### Tableau de bord — granularité

- **Niveau 1 stratégique** (slide hero) → ~10 KPI agrégés en codes vert/orange/rouge — vue COMEX
- **Niveau 2 tactique** (drill-down mentionné) → ~30 KPI détaillés — vue DSI/RSSI

---

## 👥 Équipe

| Membre | GitHub | Rôle (à confirmer demain) |
|---|---|---|
| BOUFFARD PICARD Clément | TBD | TBD |
| BREMAUD Benoît | benoit-bremaud | Coordination + préparation contenu |
| GIANOLA Thibaut | TBD | TBD |
| MARQUES Catarina | TBD | TBD |

---

## 📅 Logistique

- **Soutenance** : 4 mai 2026 (créneaux possibles 8h45-12h45 ou 13h45-16h45)
- **Stratégie** : prêts dès 8h45
- **Format livrable** : PDF (Canva) — 20 min oral + 5-15 min Q&A
- **Cible note** : 18-20 / 20

---

## 📊 Grille de notation (rappel)

| Critère | Pts | Stratégie |
|---|---|---|
| Choix du sujet | 3 | ✅ Sujet sérieux et pertinent (Doctolib + ISO 27001) |
| Support de présentation | 5 | 🔵 Slides Canva propres + maquette dashboard + schémas |
| Maîtrise du sujet (oral) | 5 | 🔵 Connaître ITIL, ISO 27001, PDCA, EBIOS — pas réciter |
| Communication orale | 3 | 🔵 Regarder public, alternance parole/silence |
| Q&A | 3 | 🔵 Anticiper questions, équipe complémentaire |
| Respect du temps | 1 | 🔵 Chronométrer, viser 4-5 min/personne |
| **TOTAL** | **20** | **Cible : 18-20** |

**Bonus implicite activé** : démo live de secret scanning insérée en S11.5 — TruffleHog en local sur repo piégé, doublé de screenshots GitGuardian dans S11 comme filet visuel (DEC-009 v3, DEC-045). Variante drill-down préparée pour Q&A (DEC-046). Setup détaillé : `demo/SETUP.md`.
