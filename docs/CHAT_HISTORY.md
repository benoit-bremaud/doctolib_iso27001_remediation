# Historique de session — Brainstorm complet du 3 mai 2026

> Ce document récapitule l'intégralité de la session de préparation menée le 3 mai 2026 entre Benoît BREMAUD et Claude (Opus 4.7), pour le projet collectif M1 Pilotage de la Stratégie SI à présenter le 4 mai 2026.
>
> **Objectif de ce document** : permettre à toute personne qui ouvre le repository de reprendre le contexte sans avoir vécu la session.

---

## 📚 Contexte initial

### Le module et l'exercice
- **Module** : Pilotage de la stratégie SI — M1 Ynov
- **Intervenant** : Ivan Tancovich (Tanco & Co · Skyprotect.com · Chepakee)
- **Calendrier** : 28h sur 4 sessions (06/03, 26/03, 27/03, 04/05/2026)
- **Livrable** : 1 support de présentation PDF + oral collectif
- **Format** : groupe de 3 ou 4, 18-30 min total (~5 min/personne) + 5-15 min Q&A
- **Notation** : sur 20, cible 18-20

### Documents fournis en début de session
1. `Support Pilotage de la Stratégie SI 2026.pdf` (89 slides cours)
2. Procès-verbal du brainstorm 27/03 (équipe Doctolib)
3. Summary Plaud du brainstorm 27/03
4. Transcript du cours magistral du 27/03 (avec grille de notation détaillée)
5. Notes manuscrites de Catarina MARQUES

### Équipe (4 personnes)
- BOUFFARD PICARD Clément
- BREMAUD Benoît (coordinateur de la session)
- GIANOLA Thibaut
- MARQUES Catarina

---

## 🚨 Diagnostic stratégique de la session

### Tension identifiée au démarrage
Le brainstorm initial du 27/03 avait produit un **projet de remédiation cybersécurité** (CI/CD, SAST, ISO 27001) très solide techniquement, **mais le sujet de présentation imposé page 88 du cours était « Présentez-moi votre tableau de bord pour piloter votre IT »**.

### Levée du doute (transcript prof 27/03)
Le transcript du cours magistral a révélé que le prof Tancovich a explicitement **élargi le sujet** : « Choix des sujets vaste et libre, quasiment impossible de faire du hors-sujet ». Sujets cités : BI, monitoring temps réel, ITIL, ISO 27001, fluid log, Wazuh, IA en entreprise, Claude.

### Réorientation actée
Le sujet final retenu (DEC-001 v2) **réconcilie les deux** :
> « **Pilotage SI de crise : remédiation et reconquête ISO 27001 chez Doctolib** »
>
> Scénario avant-vente : un cabinet de conseil DSI/cybersécurité est mandaté par Doctolib après la perte de leur certification ISO 27001 suite à la découverte de tokens de production sur le dark web. La présentation expose la stratégie de pilotage SI pour sortir de crise, reconquérir la certification, et installer une gouvernance durable. **Le tableau de bord stratégique** est l'épine dorsale du dispositif.

Cette formulation :
- ✅ Récupère 100% du brainstorm 27/03
- ✅ Intègre le tableau de bord (slide 88)
- ✅ Permet une démo (bonus points implicites)
- ✅ Colle au scénario avant-vente recommandé par le prof

---

## 🎯 Méthodologie de la session

### 6 vagues de brainstorm structurées
| Vague | Thème | Décisions actées |
|---|---|---|
| V1 | Cadrage (entreprise, public, posture) | DEC-001 à DEC-019 |
| V2 | Axes de progrès (5 chantiers) | DEC-021 à DEC-027 |
| V3 | Objectifs de performance chiffrés | DEC-028 à DEC-031 |
| V4 | Indicateurs (KPI N1/N2) | DEC-032 à DEC-035 |
| Audit | Sourcing (cours/brainstorm/industrie) | DEC-036 à DEC-038 |
| Stratégie | Flatterie élégante prof | DEC-039 |
| V5 | Structure du tableau de bord | (intégrée dans plan) |
| V6 | Outils, coûts, gouvernance, compétences | DEC-040 à DEC-043 |
| Plan | Plan détaillé 21 slides | DEC-044 |

### Outils utilisés pendant la session
- **AskUserQuestion** (Claude Code) : pour structurer les choix par options classées
- **TodoWrite** : pour tracker la progression
- **Bash + Write/Edit** : pour générer et committer les fichiers
- **MCP Canva** : à utiliser dans la prochaine session pour générer les slides

### Préférences du commanditaire (Benoît)
- ADR format avec décisions tracées (DEC-XXX)
- Recommandations ranking-based (« OK reco » accepté en réponse rapide)
- Cadence Hybride (Deep sur fondations, Express sur opérationnel)
- Préparation 100% solo le 03/05, distribution équipe le 04/05 matin

---

## 🏗️ Architecture du dossier livrable

```
doctolib_iso27001_remediation/
├── README.md                          # Présentation projet + équipe
├── .gitignore
├── docs/
│   ├── SYNTHESE.md                    # Cadre global du dossier
│   ├── ADR.md                         # 47 décisions ADR tracées
│   ├── KPI_LIST.md                    # 10 KPI N1 + 15 KPI N2
│   ├── PLAN_PRESENTATION.md           # Plan détaillé 21 slides
│   ├── QA_JURY.md                     # 28 questions probables + réponses cadrées
│   └── CHAT_HISTORY.md                # Ce document
├── slides/                            # (vide, pour exports Canva)
├── demo/                              # (vide, pour démo live le cas échéant)
└── assets/                            # (vide, pour images/schémas)
```

---

## 📊 Synthèse des décisions stratégiques (47 ADR)

### Cadrage et identité du projet
- **DEC-001 v2** : Sujet « Pilotage SI de crise Doctolib »
- **DEC-011** : Entreprise = Doctolib (santé/HDS)
- **DEC-012** : Posture cabinet conseil avant-vente
- **DEC-013** : Public cible = COMEX Doctolib (DG, DSI, RSSI, DAF, DPO)
- **DEC-014** : Périmètre SI = CI/CD + production + sécurité
- **DEC-016** : Niveau technique mais accessible
- **DEC-017** : Déclencheur = pentest ISO 27001 → tokens dark web
- **DEC-018** : Storytelling 3 actes (Avant / Pendant / Après)

### Référentiels mobilisés
- **DEC-015** : ISO 27001 + HDS + RGPD + ITIL (obligatoires)
- **DEC-024** : PDCA + CQQCOQP + Grille ISO 27005 + EBIOS/MEHARI
- **DEC-039** : 10 commandements + devise EFFICACITÉ–SIMPLICITÉ–PERFORMANCE en clôture

### Stratégie 5 axes / 3 vagues
- **DEC-021** : 5 axes — Sécurité, CI/CD, Conformité, Gouvernance, Compétences
- **DEC-022** : Roadmap 3 vagues — Urgence J+30 / Court terme J+90 / Long terme J+365
- **DEC-027** : Livrables phares par axe (Playbook, Pipelines, Plan ISO, Dashboard, Formation)

### Tableau de bord
- **DEC-023** : Niveau 1 stratégique (vue COMEX, ~10 KPI) + Niveau 2 tactique (~30 KPI drill-down)
- **DEC-028** : 2 KPI par axe au N1 → 10 KPI total
- **DEC-029** : Format mixte (% + valeurs absolues)
- **DEC-030** : 3 horizons J+30 / J+90 / J+365
- **DEC-031** : Seuils hybrides (universel + dérogations)
- **DEC-032** : Liste validée (cf. KPI_LIST.md)
- **DEC-033** : 15 KPI N2 sans cibles chiffrées
- **DEC-034** : Cartes KPI + jauges + sparklines
- **DEC-035** : Badge source sous chaque KPI

### Gouvernance et compétences
- **DEC-042** : Pyramide 3 niveaux op/tac/strat
- **DEC-043** : Formation 3 niveaux (sensibilisation TOUS / DevSecOps IT / certif individuelles)

### Coûts et ROI
- **DEC-041** : Fourchettes annuelles par axe + slide « coût de la non-conformité »

### Sourcing rigoureux
- **DEC-036** : Référentiels industrie cités (DORA, ANSSI, CNIL, OWASP, NIST CSF)
- **DEC-037** : Outils présentés comme exemples non prescriptifs
- **DEC-038** : Cibles présentées comme benchmarks cabinet

### Plan de présentation
- **DEC-044** : 21 slides en 4 actes, 5 min/personne (cf. PLAN_PRESENTATION.md)

---

## 🎤 Plan de présentation (résumé)

Cf. `docs/PLAN_PRESENTATION.md` pour le détail.

**Structure** : 21 slides en 4 actes (numérotation Canva 1-21)
- Acte 1 (P1, 5 min) : AVANT la crise — État de l'art Doctolib (S1-S4)
- Acte 2 (P2, 5 min) : PENDANT la crise — Diagnostic (S5-S8)
- Acte 3 (P3, 5 min) : APRÈS — Stratégie de remédiation (S9-S15, incluant la démo live S12)
- Acte 4 (P4, 5 min) : PILOTAGE — Tableau de bord & gouvernance (S16-S21)

**Slides clés** :
- S6 : Diagnostic CQQCOQP (cours Tancovich p.8)
- S7 : Cartographie risques ISO/IEC 27005 (cours p.22)
- S9 : Démarche PDCA + 6 étapes (cours p.30 + p.54-55)
- S12 : Démo live secret scanning TruffleHog
- S16 : **Maquette tableau de bord N1** (10 KPI cartes + jauges)
- S20 : 10 commandements adaptés à Doctolib (cours p.88) + devise EFFICACITÉ-SIMPLICITÉ-PERFORMANCE (p.89)

---

## 🛡️ Préparation Q&A (28 questions anticipées)

Cf. `docs/QA_JURY.md` pour le détail.

**Catégories couvertes** :
- Sujet/scénario (Q1-Q3)
- Méthodologie/cours (Q4-Q6)
- KPI/dashboard (Q7-Q10)
- Outils techniques (Q11-Q13)
- Coûts et ROI (Q14-Q16)
- Conformité (Q17-Q18)
- Gouvernance (Q19-Q20)
- Pièges et questions ouvertes (Q21-Q25)
- Démo live secret scanning (Q26-Q28)

**Phrases magiques** et **règles de communication** documentées en fin de fichier.

---

## ✅ État du livrable au 03/05 fin de soirée

| Livrable | Statut | Localisation |
|---|---|---|
| Cadrage stratégique | ✅ Bouclé | `docs/SYNTHESE.md` |
| 47 décisions ADR | ✅ Tracées | `docs/ADR.md` |
| Liste KPI N1+N2 | ✅ Validée | `docs/KPI_LIST.md` |
| Plan détaillé 21 slides | ✅ Rédigé | `docs/PLAN_PRESENTATION.md` |
| Q&A jury 28 questions | ✅ Préparé | `docs/QA_JURY.md` |
| Repo Git initial | ✅ 5 commits | `.git/` |

### À faire avant la soutenance
- 🔵 **Génération slides Canva** via MCP (basé sur `PLAN_PRESENTATION.md`)
- 🔵 **Décision démo live** (différée par décision Benoît)
- 🔵 **Relecture finale** par Benoît (review collective avec l'équipe demain)
- 🔵 **Distribution rôles** (mapping P1/P2/P3/P4 à confirmer demain matin)
- 🔵 **Répétition chronométrée** demain matin avec les 4 personnes

---

## 🎯 Stratégie de notation visée : 18-20/20

### Grille du prof (transcript 27/03)
| Critère | Points | Notre stratégie |
|---|---|---|
| Choix du sujet | 3 | Doctolib + ISO 27001 = sujet sérieux et pertinent |
| Support de présentation | 5 | 21 slides Canva pro + maquette dashboard détaillée |
| Maîtrise du sujet (oral) | 5 | Référentiels cours cités explicitement (PDCA, CQQCOQP, ISO 27005, EBIOS, ITIL, OPEX/CAPEX, 10 commandements) |
| Communication orale | 3 | Répétitions chronométrées + tips oral (regard public, position latérale) |
| Q&A | 3 | 5 slides bonus en réserve + 28 réponses cadrées préparées |
| Respect du temps | 1 | Chronomètre, 4-5 min/personne, fallback documenté |

### Bonus implicite (transcript prof)
- 🎁 Démo live S12 validée (DEC-009 v3) — TruffleHog en local, doublé de screenshots GitGuardian sur S11
- 🎁 Flatterie élégante : 10 commandements + devise + Tanco/Skyprotect/Chepakee cités

---

## 🧠 Méthode appliquée — pourquoi ça marche

1. **Réorientation stratégique** au début : on a évité le piège du « tableau de bord pur » qui aurait perdu tout le travail du brainstorm 27/03.
2. **5 axes alignés sur les 8 objectifs pédagogiques du cours** : on a explicitement cherché à cocher chaque case du programme.
3. **47 décisions ADR tracées** : tout est défendable, rien n'est arbitraire.
4. **Audit sourcing transparent** : on distingue clairement ce qui vient du cours, du brainstorm équipe, et des référentiels industrie.
5. **Storytelling 3 actes** : structure narrative qui capte l'auditoire (mise en situation « 8h00, un mail change tout »).
6. **Flatterie tactique mais sincère** : reprise des 10 commandements et de la devise du prof comme conclusion. Pas de la flagornerie : on s'approprie le cadre.
7. **Q&A pré-mâchée** : 28 questions probables + 28 réponses cadrées + 5 slides bonus en réserve.
8. **Démo bonus** : laissée en option pour ne pas se mettre en risque, mais ouverte si l'équipe a 1h ce soir.

---

## 📝 Note pour la prochaine session de travail

Quand on rouvre ce dossier (probablement le 04/05 matin avec l'équipe ou en solo Benoît plus tard ce soir), les actions immédiates sont :
1. Lire `README.md` pour le contexte
2. Lire `docs/SYNTHESE.md` pour le cadre
3. Lire `docs/PLAN_PRESENTATION.md` pour la matière à présenter
4. Lire `docs/QA_JURY.md` pour s'entraîner aux réponses
5. **Lancer la génération Canva** via MCP en se basant sur le plan
6. **Décider de la démo live** (DEC-009 en attente)
7. **Faire la relecture finale** (review Q&A avec Benoît)

---

*Document généré pendant la session du 03/05/2026 par Claude Opus 4.7 en collaboration avec Benoît BREMAUD.*

---

## 🔁 Suite de session — soir du 03/05/2026 (handoff workspace)

> Reprise après bascule vers un nouveau workspace. Cette section couvre les chantiers complétés en soirée : démo live, relecture finale, génération Canva.

### 1. Décision démo live (DEC-009 v3 + DEC-045 + DEC-046)

**Tension initiale** : DEC-009 v2 prévoyait un backup vidéo. Le commanditaire indique ne pas être à l'aise avec la production vidéo → bascule sur une stratégie sans vidéo.

**Décision finale (hybride A+C)** :

- **Démo principale en S12** (juste après l'axe Sécurité S11) — TruffleHog en local sur un repo de démo piégé contenant un faux token AWS. ~75 sec.
- **Filet visuel** : screenshots GitGuardian intégrés à S11 — si la démo plante, P3 dit « on a vu le résultat sur les screenshots » et enchaîne sur S12 sans rupture.
- **Variante Q&A drill-down** (DEC-046) : 2e repo piégé `demo-leak-deep` avec un token GCP enfoui dans 5 commits + faux revert. Activable seulement si question pointue type Q22/Q28.
- **Pilote** : P3 (continuité Acte 3, pas de passage de témoin micro/clavier).

**Artefacts livrés** :
- `demo/SETUP.md` — install TruffleHog + commandes + procédure backup
- `demo/setup-repos.sh` — script de génération automatique des deux repos piégés (5 + 8 commits, tokens AWS/GCP au format strict mais pseudo-aléatoires — cf. DEC-049, le préfixe `FAKE_` initialement prévu a été retiré car il cassait la détection)
- Slide S12 ajoutée au plan + timing recalibré (Acte 3 passe à 6'30)

**Action manuelle requise ce soir** : `bash demo/setup-repos.sh` après installation de TruffleHog (commande dans `demo/SETUP.md`).

### 2. Relecture finale (corrections de cohérence)

7 incohérences détectées et corrigées :
- QA_JURY Q11 reformulée pour aligner avec DEC-045 (les deux outils, pas l'un OU l'autre)
- QA_JURY Q22 enrichie avec trigger drill-down DEC-046
- QA_JURY Q26 à Q28 ajoutées (3 questions dédiées à la démo)
- SYNTHESE table méthodes du cours étendue (6 étapes + 10 commandements + devise + OPEX/CAPEX + ITIL)
- SYNTHESE bonus implicite aligné DEC-009 v3
- PLAN tip oral « cours p.?? » comblé (transcript 27/03)
- README mention `demo/` détaillée

### 3. Génération du deck Canva (DEC-047 + DEC-048)

**Approche retenue** : nouveau design from scratch via MCP Canva `generate-design`. Le Canva existant de la collègue (`DAHIobehZq4` « Stratégie Digitale », 13 pages) couvrait 30% du périmètre, avec des restes de template `borcelle / centre hospitalier` non purgés et un sommaire hôpital générique hors-sujet.

**Workflow réalisé** :
1. OAuth MCP Canva (déjà autorisé sur autre projet → session partagée)
2. Inspection du Canva existant (`get-design-content`) → verdict refonte
3. `list-brand-kits` → vide (pas de brand kit Doctolib préconfiguré)
4. `generate-design` en mode `comprehensive` avec brief blindé (~1500 mots) → 4 candidats produits
5. Choix candidat **B** (21 slides pile, style préféré)
6. `create-design-from-candidate` → design `DAHIpQu7ME4` matérialisé
7. Audit slide-par-slide via `get-design-content` + `get-presenter-notes`

**Lien deck éditable** : https://www.canva.com/d/vT6CJJ5zyEDt2e5

**Verdict audit** :
- ✅ Structure 4 actes respectée
- 🔴 3 slides critiques à compléter manuellement : S16 (maquette dashboard, cœur du sujet), S20 (10 commandements, flatterie élégante), S21 (template lorem ipsum à purger)
- 🟡 ~10 slides à étoffer (S3, S4, S6, S7, S8, S10, S14, S17, S18)
- ❌ Presenter notes vides sur les 21 slides (API d'écriture non exposée par MCP)

**3 livrables résiduels produits dans `slides/`** pour piloter la finalisation manuelle :
- `PRESENTER_NOTES.md` — 21 notes orales détaillées prêtes à coller dans Canva (~10 min copy-paste)
- `RETOUCHES_CANVA.md` — checklist priorisée 🔴/🟡/🟢 (estimation min 55 min, recommandé 2h)
- `REPARTITION_ROLES.md` — mapping P1/P2/P3/P4 + checklists individuelles + protocole répétition chronométrée

### 4. État final du livrable au 04/05 matin

| Livrable | Statut | Localisation |
|---|---|---|
| Cadrage stratégique | ✅ Bouclé | `docs/SYNTHESE.md` |
| 47 décisions ADR | ✅ Tracées | `docs/ADR.md` |
| Liste KPI N1+N2 | ✅ Validée | `docs/KPI_LIST.md` |
| Plan détaillé 21 slides | ✅ Rédigé | `docs/PLAN_PRESENTATION.md` |
| Q&A jury 28 questions | ✅ Préparé | `docs/QA_JURY.md` |
| Setup démo TruffleHog | ✅ Documenté | `demo/SETUP.md` + `demo/setup-repos.sh` |
| Deck Canva (squelette 21 slides) | ✅ Matérialisé | https://www.canva.com/d/vT6CJJ5zyEDt2e5 |
| Notes orales par slide | ✅ Rédigées | `slides/PRESENTER_NOTES.md` |
| Checklist retouches Canva | ✅ Priorisée | `slides/RETOUCHES_CANVA.md` |
| Mapping rôles P1/P2/P3/P4 | ✅ Documenté | `slides/REPARTITION_ROLES.md` |

### 5. Reste à faire le 04/05 matin (équipe)

1. **TruffleHog** : installation + `bash demo/setup-repos.sh` + dry-run de la démo S12
2. **Canva retouches** : checklist `slides/RETOUCHES_CANVA.md` — priorité 🔴 obligatoire (S16, S20, S21)
3. **Notes orales** : copy-paste des 21 blocs de `slides/PRESENTER_NOTES.md` dans les Speaker Notes Canva
4. **Mapping rôles** : valider le P1/P2/P3/P4 selon profils et préférences de l'équipe (`slides/REPARTITION_ROLES.md`)
5. **Répétition chronométrée** end-to-end avec démo live S12

---

*Section ajoutée pendant la suite de session du soir 03/05/2026.*
