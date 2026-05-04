# Plan détaillé de présentation — 4 mai 2026

> **20 minutes (4 × 5 min/personne) + 5-15 min de Q&A**
> 21 slides au total (numérotation Canva 1-21, alignée avec deck matérialisé), ~1 min par slide en moyenne

---

## 🎬 Vue d'ensemble — 4 actes, 4 personnes

| Acte | Titre | Slides | Personne | Durée |
|---|---|---|---|---|
| 🟦 **Acte 1** | AVANT la crise — État de l'art Doctolib | S1 → S4 | P1 | 5 min |
| 🟧 **Acte 2** | PENDANT la crise — Diagnostic | S5 → S8 | P2 | 5 min |
| 🟨 **Acte 3** | APRÈS — Notre stratégie de remédiation | S9 → S14 | P3 | 5 min |
| 🟩 **Acte 4** | LE PILOTAGE — Tableau de bord & gouvernance | S16 → S21 | P4 | 5 min |

---

## 🎯 Suggestion de répartition (à valider demain avec l'équipe)

> Mapping fonctionnel basé sur la recommandation prof (commerce / technique / démo). À ajuster selon profils des membres.

| Personne | Acte | Profil suggéré | Pourquoi ce mapping |
|---|---|---|---|
| **P1** | Acte 1 (intro) | Aisé à l'oral, posture commerciale | C'est l'accroche du COMEX, il faut capter l'auditoire |
| **P2** | Acte 2 (diagnostic) | Profil technique/cyber, calme | Présenter une crise demande de la posture, ne pas paniquer |
| **P3** | Acte 3 (stratégie) | Pédagogue, structuré | 6 slides à enchaîner clairement, vulgariser CI/CD/SAST |
| **P4** | Acte 4 (TdB + clôture) | Senior, à l'aise avec data | Présenter le tableau de bord = clou du spectacle, la conclusion ferme la note |

---

## 🟦 ACTE 1 — AVANT LA CRISE (P1, 5 min)

### Slide 1 — Cover

- **Titre** : « Pilotage SI de crise : remédiation et reconquête ISO 27001 chez Doctolib »
- **Sous-titre** : Stratégie d'avant-vente — Cabinet de conseil DSI/cybersécurité
- **Auteurs** : BOUFFARD PICARD Clément · BREMAUD Benoît · GIANOLA Thibaut · MARQUES Catarina
- **Mention** : M1 — Pilotage de la stratégie SI · Ynov · 4 mai 2026
- **Visuel** : palette Doctolib (bleu #0070dd) + accent rouge crise

### Slide 2 — Phrase pivot

- **Titre** : « Une crise, trois objectifs, un cabinet »
- **Contenu** : reprise de la phrase pivot du dossier
- **Visuel** : 3 icônes (Sortir / Reconquérir / Pérenniser) + logo cabinet fictif
- **Source** : Diagnostic d'avant-vente cabinet conseil

### Slide 3 — Doctolib & enjeux santé

- **Titre** : « Doctolib : un acteur critique de la santé numérique »
- **Bullets** :
  - 80M+ patients en Europe, 300k+ professionnels de santé
  - Données de santé = catégorie ultra-sensible (RGPD art. 9 + HDS)
  - Disponibilité = enjeu vital (un patient ne peut pas attendre)
- **Visuel** : carte Europe + chiffres + icônes (RGPD, HDS, ISO 27001)
- **Référentiel cité** : RGPD, HDS

### Slide 4 — État DSI Doctolib AVANT la crise

- **Titre** : « Une DSI mature en apparence, fragile en réalité »
- **Bullets** :
  - Déploiements SSH manuels sur VM, scripts non versionnés
  - Pas de scan de sécurité bloquant en pipeline
  - Absence de rotation systématique des secrets
  - Confiance excessive dans la maturité interne
- **Citation à l'oral** : « On était persuadés d'être au top » (transcript 27/03)
- **Visuel** : illustration cours p.9 (« Chaque année, l'obsolescence informatique continue à faire des victimes »)

---

## 🟧 ACTE 2 — PENDANT LA CRISE (P2, 5 min)

### Slide 5 — Le déclencheur

- **Titre** : « 8h00 — un mail change tout »
- **Hook narratif** : mise en situation
- **Bullets** :
  - Audit annuel ISO 27001 commandité par la direction
  - Phase pentest boîte noire → boîte grise (cours p.24, sourcé)
  - Auditeur : « Un de vos tokens de production circule sur le dark web. »
- **Visuel** : capture d'écran fictive d'un mail + notification dark web

### Slide 6 — Diagnostic CQQCOQP (méthode Tancovich p.8)

- **Titre** : « CQQCOQP — Que s'est-il passé ? »
- **Tableau** : Quoi / Qui / Où / Quand / Comment / Combien / Pourquoi
- **Réponse cas Doctolib** : token API admin commité en clair → indexé par scrapers IA → revendu sur forums dark web → exploité ?
- **Référentiel cité** : **CQQCOQP — méthode du cours**

### Slide 7 — Cartographie des risques (grille ISO/IEC 27005, cours p.22)

- **Titre** : « Une non-conformité majeure — gravité 6/8 »
- **Visuel central** : grille 5×5 probabilité × gravité (cours p.22 reproduite)
- **Position du risque** : probabilité « moyenne » × gravité « très élevée » → **6/8** (= refus de certif)
- **Référentiel cité** : **Grille ISO/IEC 27005 du cours**

### Slide 8 — Conséquences en cascade

- **Titre** : « De l'incident à la perte de confiance »
- **Bullets** :
  - 🔴 Perte de la certification ISO 27001 (renouvellement refusé)
  - 🔴 Notification CNIL obligatoire (RGPD art. 33-34)
  - 🟠 Fragilisation conformité HDS
  - 🟠 Risque de churn clients (cliniques, groupes hospitaliers)
  - 🟠 Risque réputationnel (presse spécialisée santé)
- **Visuel** : domino effect schéma
- **Référentiel cité** : RGPD, HDS, ISO 27001

---

## 🟨 ACTE 3 — APRÈS : NOTRE STRATÉGIE DE REMÉDIATION (P3, 5 min)

### Slide 9 — Notre démarche méthodologique

- **Titre** : « Notre démarche : PDCA + méthode des 6 étapes »
- **Visuel** : Roue de Deming (cours p.30) + tableau des 6 étapes (cours p.54-55) côte à côte
- **Références citées** : **PDCA / Roue de Deming + méthodologie 6 étapes du cours Pilotage SI**

### Slide 10 — 5 axes + roadmap 3 vagues

- **Titre** : « Notre stratégie : 5 axes, 3 vagues »
- **Visuel** :
  - 5 axes en hexagones (Sécurité / CI/CD / Conformité / Gouvernance / Compétences)
  - 3 vagues temporelles : 🚨 Urgence J+30 / ⚙️ Court terme J+90 / 🏛️ Long terme J+365
- **Lien direct** avec les KPI du tableau de bord présenté en Acte 4

### Slide 11 — Axe 1 Sécurité (avec écosystème outils)

- **Titre** : « Axe 1 — Sécurité & gestion des risques »
- **Livrable phare** : Playbook fuite de secrets + rotation Vault
- **Écosystème outils** (présentés comme exemples du marché, non prescriptif) :
  - Secret scanning : **GitGuardian** (screenshots intégrés, voir ci-dessous), **TruffleHog** (démo live S12)
  - Vault : HashiCorp Vault, AWS Secrets Manager
  - SIEM : Wazuh (cité par le prof, transcript 27/03), Splunk
- **Visuels intégrés** :
  - Screenshot GitGuardian — alerte sur token AWS leaké (UI dashboard)
  - Screenshot GitGuardian — vue détail incident avec remédiation suggérée
- **Référentiel cité** : Méthodes ANSSI, **EBIOS / MEHARI** (cours p.21)
- **Transition oral** : « Pour vous montrer ce que ça donne en pratique, on vous fait tourner un secret scanner en direct. »

### Slide 12 — 🔴 LIVE — Secret scanning en action (démo)

- **Format** : pas de slide visuelle classique → bascule sur **terminal plein écran**
- **Outil** : TruffleHog (installé localement, repo de démo dans `demo/demo-leak-repo/`)
- **Commande exécutée à l'écran** : `trufflehog git file://./demo-leak-repo --no-update --no-verification`
- **Scénario** : repo piégé contenant un faux token AWS commité 4 commits en arrière → détection immédiate, sortie colorée, identification du commit + ligne + secret
- **Durée cible** : 60-90 sec
- **Pilote** : P3 (continuité Acte 3)
- **Backup en cas de crash** : screenshots GitGuardian S11 servent de preuve visuelle. P3 dit « on a vu le résultat, on enchaîne sur l'industrialisation » et passe directement à S13.
- **Variante Q&A** (DEC-046) : 2e repo `demo/demo-leak-deep/` avec token GCP enfoui dans 5 commits, à activer si question pointue sur la détection de secrets historiques.
- **Référentiel cité** : OWASP Secrets Management Cheat Sheet, ANSSI guide d'hygiène secrets
- **Transition sortie** : « Détection en quelques secondes, alerte poussée dans le SIEM. On industrialise ça avec la CI/CD →» → S13

### Slide 13 — Axe 2 Industrialisation CI/CD (avec écosystème outils)

- **Titre** : « Axe 2 — Industrialisation CI/CD »
- **Livrable phare** : Pipelines GitHub Actions avec quality gate bloquant
- **Écosystème outils** :
  - CI/CD : GitHub Actions, GitLab CI, Jenkins
  - SAST : SonarQube, Snyk, Veracode
  - DAST : OWASP ZAP, Burp Suite
- **Référentiel cité** : DORA metrics, OWASP

### Slide 14 — Axe 3 Conformité (avec écosystème outils)

- **Titre** : « Axe 3 — Conformité réglementaire »
- **Livrable phare** : Plan ISO 27001 + dossier HDS + registre RGPD
- **Écosystème outils** :
  - GRC : Vanta, Drata
  - Documentation : Confluence + templates ANSSI
- **Référentiels cités** : **ISO 27001 + HDS + RGPD**, recommandations CNIL

### Slide 15 — Axes 4 & 5 (Gouvernance + Compétences)

- **Titre** : « Axes 4 & 5 — Pilotage et culture »
- **Bloc Gouvernance** :
  - Tableau de bord stratégique (présenté en Acte 4)
  - 3 comités (op / tac / strat)
- **Bloc Compétences** :
  - Sensibilisation TOUS (e-learning trimestriel)
  - Formation cyber DevSecOps (équipes IT)
  - Certifications individuelles (ISO 27001 LI, OSCP, CISSP)
  - Phishing simulé trimestriel
- **Référentiel cité** : **ITIL** (cours p.46-47), recommandations ANSSI

---

## 🟩 ACTE 4 — LE PILOTAGE (P4, 5 min)

### Slide 16 — Le tableau de bord stratégique — vue COMEX (N1)

- **Titre** : « Notre tableau de bord stratégique — Niveau 1 (COMEX) »
- **Visuel central** : maquette du dashboard avec les **10 KPI N1** (5 axes × 2 KPI)
  - Cartes KPI + jauges + sparklines + codes couleur 🟢🟠🔴
  - Badge source discret sous chaque KPI
- **Argumentaire oral** : « chaque KPI répond à une préoccupation d'un membre du COMEX »
- **Référentiel** : méthode 6 étapes Tancovich p.55, Gartner BI standards

### Slide 17 — Drill-down Niveau 2 (vue DSI/RSSI)

- **Titre** : « Niveau 2 — drill-down tactique pour la DSI »
- **Visuel** : exemple détaillé sur l'**Axe 1 Sécurité** (3 KPI N2 : vulnérabilités CVSS≥9, délai rotation secrets, couverture scan)
- **Mention** : 15 KPI N2 au total, structure identique sur les 4 autres axes

### Slide 18 — Gouvernance 3 niveaux

- **Titre** : « Une gouvernance pour piloter dans la durée »
- **Visuel** : pyramide 3 niveaux
  - 🟦 Stratégique (COMEX) — trimestriel — N1
  - 🟪 Tactique (DSI + RSSI + DAF) — mensuel — N1+N2
  - 🟧 Opérationnel (RSSI + équipes) — hebdomadaire — N2
- **Référentiel cité** : **ITIL gouvernance des services**

### Slide 19 — Coûts + ROI + coût de la non-conformité

- **Titre** : « L'investissement à la mesure de l'enjeu »
- **Tableau** :
  - **Investissement annuel par axe** (fourchettes, total ~500k-1.2M€/an)
  - **CAPEX vs OPEX** (cours p.86)
  - **Coût de la non-conformité** :
    - Amende RGPD : jusqu'à **4% du CA mondial** ou 20M€
    - Perte ISO 27001 : -X% revenus B2B (estimation cabinet)
    - Coût d'une fuite : ~4M€ (rapport IBM Cost of Data Breach)
- **Référentiel cité** : OPEX/CAPEX cours p.86, IBM CoBR, RGPD art. 83

### Slide 20 — Conclusion : nos 10 principes directeurs

- **Titre** : « Notre engagement — 10 principes pour piloter dans la durée »
- **Reprise (adaptée à Doctolib) des 10 commandements du cours p.88** :
  1. Du temps pour la sécurité, on dégagera
  2. Sur une démarche structurée, on s'appuiera
  3. La sécurité by design, on concevra
  4. Le métier, on n'alourdira pas
  5. Ni paranoïa ni angélisme
  6. Le mode de pensée de l'attaquant, on adoptera
  7. La confiance n'exclut pas le contrôle
  8. Humbles mais déterminés
  9. De ses erreurs et de celles des autres, on apprendra
  10. L'inévitable on refusera, l'inattendu on envisagera
- **Devise de fermeture** : **« EFFICACITÉ — SIMPLICITÉ — PERFORMANCE »** (cours p.89)
- **Référentiel cité** : **directement la conclusion du cours Tancovich**

### Slide 21 — Merci + Q&A

- **Titre** : « Merci. Vos questions ? »
- **Visuel** : groupe de l'équipe (4 noms) + crédits
- **Mention** : « Méthodologie inspirée du cours Pilotage de la Stratégie SI — Ivan Tancovich · Tanco & Co · Skyprotect.com · Chepakee »

---

## 🎁 Slides bonus optionnelles (en réserve si Q&A)

| # | Sujet | À afficher si... |
|---|---|---|
| B1 | Cas Trivy supply chain | Question sur les supply chain attacks |
| B2 | Détail Wazuh / SIEM open source | Question technique cyber |
| B3 | Comparaison méthodes EBIOS vs MEHARI | Question méthodologie risques |
| B4 | Détail OPEX/CAPEX par outil | Question DAF sur le chiffrage |
| B5 | Plan formation détaillé par profil | Question DRH sur les compétences |

---

## ⏱️ Chronométrage cible (pour répétition)

| Acte | Durée cible | Tolérance |
|---|---|---|
| Acte 1 | 4'30 | ± 30 sec |
| Acte 2 | 4'30 | ± 30 sec |
| Acte 3 | 6'30 (7 slides incluant démo S12 ~75s) | ± 30 sec |
| Acte 4 | 4'30 (6 slides) | ± 30 sec |
| **TOTAL** | **20'00** | **± 1 min** |

Si dépassement : sacrifier slide 15 (axes 4-5) ou slide 17 (drill-down) en priorité.

**Note démo S12** : si la démo dépasse 90 sec ou plante, sortie immédiate via screenshots GitGuardian (cf. `demo/SETUP.md` backup).

---

## 🎙️ Tips oral

- **Regard public** : ne jamais tourner le dos à l'auditoire (recommandation orale du prof, transcript 27/03)
- **Position latérale** : se tenir sur le côté de l'écran, pas devant
- **Alternance parole/silence** : laisser respirer
- **Transition entre actes** : phrase de passage (« Je passe la parole à Catarina pour le diagnostic »)
- **Pas de lecture des slides** : les slides illustrent, on raconte

---

## 🎯 Cible note : 18-20 / 20

| Critère | Pts | Stratégie déployée |
|---|---|---|
| Choix du sujet | 3 | Doctolib + ISO 27001 + storytelling de crise = pertinent et sérieux |
| Support de présentation | 5 | 21 slides Canva pro + maquette dashboard + visuels riches |
| Maîtrise du sujet | 5 | Référentiels cours cités explicitement (PDCA, CQQCOQP, ISO 27005, EBIOS, ITIL, OPEX/CAPEX, 10 commandements) |
| Communication orale | 3 | Répétitions chronométrées + tips oral + storytelling 3 actes |
| Q&A | 3 | 5 slides bonus en réserve + équipe complémentaire |
| Respect du temps | 1 | Chronomètre, 4-5 min/personne, fallback prévu |
| **Bonus implicite** | — | **Démo live à confirmer** + flatterie élégante du prof (10 commandements + devise + Tanco/Skyprotect/Chepakee cités) |
