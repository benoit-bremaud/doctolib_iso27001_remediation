# Guide de retouches Canva — Slide par slide, texte exact, positionnement

> **Deck Canva** : https://www.canva.com/d/vT6CJJ5zyEDt2e5
> **Design ID** : `DAHIpQu7ME4`
>
> **Mode d'emploi** : pour chaque slide ci-dessous, tu trouveras :
> - 🔴/🟡/🟢 = priorité (rouge à faire absolument, jaune si temps, vert nice-to-have)
> - **État actuel** = ce qui est sur la slide aujourd'hui
> - **Action** = ce qu'il faut faire concrètement
> - **Texte exact** = le contenu à coller, ligne par ligne
> - **Positionnement** = où le mettre dans la slide (haut, centre, bas)
> - **Cohérence note orale** = rappel court du passage qu'on va dire à l'oral, pour vérifier que le visuel colle au discours
>
> **Ordre conseillé** : faire les 🔴 d'abord (les 3 sont indispensables), puis les 🟡 dans l'ordre de la présentation pour rester dans le flow.

---

## 🔴 SLIDE 1 — COVER

> **Note orale** : *« Bonjour. Nous sommes le cabinet [Nom]. Aujourd'hui devant vous le COMEX de Doctolib, nous présentons notre stratégie de pilotage SI suite à la crise ISO 27001... »*

### État actuel
Le titre et les noms sont OK. Manque le sous-titre qui pose la posture cabinet.

### Action
Ajouter une ligne de sous-titre sous le titre principal.

### Texte exact à coller

**Sous-titre** (sous "Pilotage SI de crise") :
```
Stratégie d'avant-vente — Cabinet de conseil DSI/cybersécurité
```

### Positionnement
Juste sous le titre principal, taille 24-28pt, italique ou couleur secondaire (gris clair) pour rester discret.

---

## 🟡 SLIDE 3 — DOCTOLIB & ENJEUX SANTÉ

> **Note orale** : *« Doctolib c'est plus de 80 millions de patients en Europe et 300 000 professionnels de santé. Vous manipulez des données de catégorie ultra-sensible : RGPD article 9, hébergement HDS obligatoire. Une fuite c'est un risque vital pour des patients. La disponibilité aussi est un enjeu vital — un médecin qui ne peut pas accéder à son agenda c'est un retard de soin. »*

### État actuel
Trop court : juste "80 millions de patients à travers l'Europe".

### Action
Étoffer avec 4 bullets pour matcher la note orale.

### Texte exact à coller

**Titre** :
```
Doctolib : un acteur critique de la santé numérique
```

**4 bullets** (ou 4 chiffres-clés en cards si template le permet) :
```
80M+ patients en Europe
300k+ professionnels de santé
Données catégorie ultra-sensible : RGPD art. 9 + HDS obligatoire
Disponibilité = enjeu vital (un retard = un retard de soin)
```

### Positionnement
4 zones égales (2×2 ou 4 colonnes) avec icônes (💊 🩺 🔒 ⏱️ ou similaire dans la bibliothèque Canva).

---

## 🟡 SLIDE 4 — DSI DOCTOLIB AVANT LA CRISE

> **Note orale** : *« Avant l'incident votre DSI était mature en apparence. Mais nos analyses révèlent une fragilité structurelle. Des déploiements SSH manuels sur VM. Des scripts non versionnés dispersés. Pas de scan de sécurité bloquant en CI/CD. Pas de rotation systématique des secrets. Et surtout, une confiance excessive dans la maturité interne — c'est cette confiance qui a empêché de voir le risque venir. »*

### État actuel
Texte trop générique ("Une DSI mature en apparence peut cacher des vulnérabilités critiques").

### Action
Remplacer par 4 bullets concrets qui matchent la note orale.

### Texte exact à coller

**Titre** :
```
Une DSI mature en apparence, fragile en réalité
```

**4 bullets** (avec un ✗ ou ⚠️ devant chacun pour souligner le négatif) :
```
Déploiements SSH manuels sur VM, sans pipeline industriel
Scripts non versionnés dispersés dans des dépôts personnels
Aucun scan de sécurité bloquant dans la chaîne CI/CD
Pas de rotation systématique des secrets de production
```

**Citation à droite ou en bas** (en italique, gros caractères) :
```
« On était persuadés d'être au top »
```

### Positionnement
4 bullets à gauche, citation à droite en italique. Citation = punchline qui appelle l'Acte 2.

---

## 🟡 SLIDE 6 — CQQCOQP

> **Note orale** : *« Notre première étape : objectiver le diagnostic avec une méthode structurée — le CQQCOQP, méthode classique du cours Pilotage SI. Quoi : un token API admin commité en clair. Qui : développeur senior sous pression. Où : dépôt GitHub d'un service back-end. Quand : commit de mai 2024 exposé pendant 11 mois. Comment : indexé par scrapers IA, revendu sur dark web. Combien : un token avec droits administrateur, accès complet aux bases médicales. Pourquoi : absence de hook secret-scanning, culture vélocité non équilibrée par culture sécurité. »*

### État actuel
3 textes flottants (Incident / Conséquences / Non-conformité) — pas la grille structurée.

### Action
Remplacer par un **tableau à 7 colonnes** ou **7 cards en grille 4+3** avec les 7 questions.

### Texte exact à coller

**Titre** :
```
CQQCOQP — Diagnostic structuré de l'incident
```

**Sous-titre** (petit, italique) :
```
Méthode du cours Pilotage SI (slide p.8)
```

**7 colonnes** (ou 7 cards), chaque case = 1 question + 1 réponse courte :

| Question | Réponse cas Doctolib |
|---|---|
| **Comment ?** | Indexé par scrapers IA, revendu sur dark web |
| **Quoi ?** | Token API admin commité en clair dans config |
| **Qui ?** | Développeur senior sous pression deadline |
| **Combien ?** | 1 token, droits admin, accès bases médicales |
| **Où ?** | Dépôt GitHub d'un service back-end |
| **Quand ?** | Commit mai 2024, exposé 11 mois |
| **Pourquoi ?** | Pas de hook secret-scanning + culture vélocité |

### Positionnement
Tableau pleine largeur, chaque colonne distinguée par couleur d'en-tête (palette bleue dégradée). Police lisible (≥14pt).

---

## 🟡 SLIDE 7 — CARTOGRAPHIE DES RISQUES (ISO/IEC 27005)

> **Note orale** : *« Nous projetons ce risque sur la grille standard ISO/IEC 27005, celle du cours. Probabilité moyenne, gravité très élevée. Position finale : 6 sur 8. Au-dessus du seuil de tolérance ISO 27001. Conséquence directe : refus de renouvellement de certification. »*

### État actuel
Texte uniquement (3 cards : Risque / Gravité / Perte de confiance), pas de grille visuelle.

### Action
Ajouter une **grille 5×5** avec le risque positionné dessus. C'est le visuel-clé de cette slide.

### Texte exact à coller

**Titre** :
```
Cartographie du risque — Grille ISO/IEC 27005
```

**Sous-titre** :
```
Méthode du cours (slide p.22)
```

**Grille à dessiner** (5×5 = Probabilité × Gravité) :
- Axe horizontal (Probabilité) : `Très faible | Faible | Moyenne | Élevée | Très élevée`
- Axe vertical (Gravité) : `Très faible | Faible | Moyenne | Élevée | Très élevée`
- Cases colorées : 🟢 vert pour les zones acceptables (bas-gauche), 🟠 orange pour les médianes, 🔴 rouge pour les zones inacceptables (haut-droit)
- **Marqueur** : un **point/cercle rouge** sur la case **(Probabilité Moyenne, Gravité Très élevée)** = colonne 3, ligne 5
- Étiquette à côté du point : `« Token leaké → 6/8 → refus certif »`

**Mention en bas** :
```
🔴 Position du risque : 6/8 — au-dessus du seuil ISO 27001
```

### Positionnement
Grille au centre (60% de la slide), légende couleurs en bas, marqueur du risque visible et annoté.

---

## 🟡 SLIDE 8 — CONSÉQUENCES EN CASCADE

> **Note orale** : *« Perte de la certification ISO 27001 : refus de renouvellement, perte de l'argument commercial B2B. Notification CNIL obligatoire sous 72 heures, RGPD article 33 et 34. Fragilisation HDS. Risque de churn clients : cliniques, hôpitaux, mutuelles. Risque réputationnel dans la presse santé. Quatre dimensions, une seule réponse : un pilotage SI structuré. »*

### État actuel
Texte trop bref. Manque les 4 conséquences en cascade.

### Action
Lister les 5 conséquences en effet domino vertical, avec code couleur 🔴 (critique) / 🟠 (élevé).

### Texte exact à coller

**Titre** :
```
De l'incident à la perte de confiance — un effet domino
```

**Liste verticale** (avec icône domino ou flèche descendante entre chaque) :
```
🔴 Perte de la certification ISO 27001 (refus de renouvellement)
🔴 Notification CNIL obligatoire sous 72h (RGPD art. 33-34)
🟠 Fragilisation conformité HDS (label santé en risque)
🟠 Risque churn clients : cliniques, hôpitaux, mutuelles
🟠 Risque réputationnel dans la presse spécialisée santé
```

**Phrase de transition en bas** :
```
4 dimensions, 1 seule réponse : un pilotage SI structuré.
```

### Positionnement
Liste verticale au centre, icônes dominos qui tombent sur le côté gauche pour symboliser la cascade.

---

## 🟡 SLIDE 9 — PDCA + MÉTHODE DES 6 ÉTAPES

> **Note orale** : *« Avant de plonger dans nos cinq axes, voici la méthode qui les structure. PDCA — la roue de Deming, fondement de l'ISO 27001 dans sa version 2022. Plan, Do, Check, Act. En complément, la méthode des six étapes du cours Tancovich, celle qui structure la conception d'un tableau de bord pilotage. »*

### État actuel
Numérotation bizarre (03, 04, 01, 02). À reordonner et clarifier.

### Action
Reordonner en 01-02-03-04 logiques, et présenter PDCA d'un côté + 6 étapes de l'autre.

### Texte exact à coller

**Titre** :
```
Notre démarche méthodologique
```

**Bloc gauche — PDCA (Roue de Deming, cours p.30)** :
```
01. PLAN — Planifier les actions
02. DO — Exécuter
03. CHECK — Vérifier les résultats
04. ACT — Ajuster et améliorer
```
(Visualiser comme une roue circulaire)

**Bloc droit — Méthode 6 étapes (cours p.54-55)** :
```
1. Définir les objectifs
2. Identifier les indicateurs
3. Définir les seuils cibles
4. Choisir les visualisations
5. Déployer
6. Itérer en continu
```

**Mention en bas** :
```
PDCA pilote la stratégie globale, les 6 étapes structurent l'outil de pilotage
```

### Positionnement
2 colonnes côte à côte (PDCA gauche en roue, 6 étapes droite en liste numérotée verticale).

---

## 🟡 SLIDE 10 — 5 AXES + 3 VAGUES

> **Note orale** : *« Notre stratégie s'organise autour de cinq axes et trois vagues temporelles. Cinq axes : Sécurité, Industrialisation CI/CD, Conformité, Gouvernance, Compétences. Trois vagues : Urgence J+30, Court terme J+90, Long terme J+365. »*

### État actuel
Mentionne 4 axes + Compétences en bas, sans les 3 vagues temporelles.

### Action
Restructurer en **5 hexagones (axes) + chronologie 3 vagues** sous les hexagones.

### Texte exact à coller

**Titre** :
```
Notre stratégie : 5 axes, 3 vagues
```

**5 hexagones (en ligne ou en pentagone)** :
```
🛡️ Sécurité & gestion des risques
⚙️ Industrialisation CI/CD
📋 Conformité réglementaire
🏛️ Gouvernance & valeur SI
👥 Compétences & culture sécurité
```

**Chronologie 3 vagues (timeline horizontale en bas)** :
```
🚨 VAGUE 1 — Urgence (J0 → J+30)
   Sécuriser, contenir, communiquer
   → Axe 1 prioritaire

⚙️ VAGUE 2 — Court terme (J+30 → J+90)
   Industrialiser, automatiser, prouver
   → Axes 2 + 3

🏛️ VAGUE 3 — Long terme (J+90 → J+365)
   Pérenniser, certifier, transformer
   → Axes 4 + 5
```

### Positionnement
Hexagones en haut (50% de la slide), timeline 3 vagues en bas (50%). Code couleur cohérent : rouge pour vague urgence, orange pour court terme, vert pour long terme.

---

## 🟡 SLIDE 14 — AXE CONFORMITÉ + OUTILS

> **Note orale** : *« Troisième axe : la conformité. Livrable phare : un Plan ISO 27001 complet, un dossier HDS à jour, et un registre RGPD opérationnel. Outils GRC du marché : Vanta ou Drata — automatisation des contrôles, génération des preuves d'audit, suivi continu. Pour Doctolib qui doit recertifier ISO 27001, Drata serait probablement préféré, mais c'est une recommandation à challenger. »*

### État actuel
Manque les outils GRC. Texte trop générique.

### Action
Ajouter le bloc « Écosystème outils » en bas avec Vanta + Drata + Confluence + ANSSI.

### Texte exact à coller

**Titre** :
```
Axe 3 — Conformité réglementaire
```

**Livrable phare** (encadré ou bloc en haut) :
```
Plan ISO 27001 + Dossier HDS + Registre RGPD
```

**Bullets centraux** (3 axes) :
```
Protection des données sensibles (ISO 27001)
Conformité HDS (santé) + RGPD (données perso)
Audits réguliers + preuves continues
```

**Bloc bas — Écosystème outils (exemples non prescriptifs)** :
```
GRC : Vanta · Drata
Documentation : Confluence + templates ANSSI
Référentiels : recommandations CNIL
```

### Positionnement
Livrable en haut (banner), bullets au centre, écosystème outils en bas dans une zone grisée discrète.

---

## 🔴 SLIDE 16 — TABLEAU DE BORD STRATÉGIQUE COMEX (CŒUR DU SUJET)

> **Note orale** : *« Voici l'outil central de notre dispositif : le tableau de bord stratégique Niveau 1, vue COMEX. Dix indicateurs, deux par axe — un de résultat, un d'activité. Trois horizons : J+30, J+90, J+365. Quelques exemples : KPI 1.1 secrets en clair = zéro strict. KPI 2.1 pourcentage pipelines avec scan bloquant = 60% J+30, 95% J+90, 100% J+365. KPI 3.1 contrôles ISO conformes : 60, 85, 100. Codes couleur vert/orange/rouge sur seuils universels. Lecture instantanée pour le COMEX. »*

### État actuel
Juste 3 chiffres flottants (10 / 85% / 4M€) — totalement insuffisant pour le cœur du sujet imposé par le prof.

### Action
Construire une **maquette dashboard** avec 10 cards KPI organisées en grille 5×2 (5 axes × 2 KPI : un résultat + un activité).

### Texte exact à coller — les 10 cards KPI

Pour chaque card, mettre dans cet ordre : **Nom court** (gras) | **Valeur cible J+365** (gros chiffre) | **Code couleur** (pastille) | **Source** (petit en bas)

**Ligne 1 — Axe Sécurité** 🛡️
```
Card 1.1
Secrets en clair
0
🟢 (objectif zéro strict)
GitGuardian / TruffleHog
```
```
Card 1.2
MTTR critique
< 4h
🟢
Wazuh / SIEM
```

**Ligne 2 — Axe CI/CD** ⚙️
```
Card 2.1
% pipelines scan bloquant
100%
🟠 (J+90 : 95%)
GitHub Actions + SonarQube
```
```
Card 2.2
Fréquence release
Continu
🟠
GitHub Actions
```

**Ligne 3 — Axe Conformité** 📋
```
Card 3.1
% contrôles ISO conformes
100%
🟠
Vanta / Drata
```
```
Card 3.2
NC majeures résiduelles
0
🔴 (zéro strict en J+365)
Audit interne
```

**Ligne 4 — Axe Gouvernance** 🏛️
```
Card 4.1
Uptime SLA
99.95%
🟢
Datadog / Grafana
```
```
Card 4.2
% roadmap remédiation
100%
🟠
Jira / PPM
```

**Ligne 5 — Axe Compétences** 👥
```
Card 5.1
Taux clic phishing
< 5%
🟠 (inversé)
KnowBe4 / Riot
```
```
Card 5.2
% équipe IT formée
100%
🟠
LMS interne
```

### Astuce Canva pour aller vite

Dans Canva, taper « **KPI dashboard** » dans la barre Templates (en haut à gauche), choisir un template avec 10 cards, et remplacer les libellés par ceux ci-dessus. **15-20 min** au total.

### Plan B si vraiment court en temps (5 min)
Mettre **4 cards seulement** (1.1 Secrets, 2.1 Pipelines, 3.1 ISO, 5.1 Phishing — un par axe principal) + une mention discrète « **et 6 autres KPI N1 — détail dans le rapport** ».

### Positionnement
Grille 5×2 au centre (occupant 80% de la slide). Légende code couleur en bas (🟢 atteint / 🟠 en cours / 🔴 alerte).

---

## 🟡 SLIDE 17 — DRILL-DOWN NIVEAU 2

> **Note orale** : *« Au-dessous du Niveau 1 stratégique, 15 indicateurs Niveau 2 tactiques — 3 par axe — pour la DSI et le RSSI. Exemple sur l'axe Sécurité : vulnérabilités CVSS supérieures à 9, délai moyen de rotation des secrets, couverture du secret scanning. Même structure sur les quatre autres axes. »*

### État actuel
Bloc texte uniquement, pas d'exemple visuel.

### Action
Ajouter un visuel **drill-down sur l'axe Sécurité** avec les 3 KPI N2.

### Texte exact à coller

**Titre** :
```
Niveau 2 — Drill-down tactique pour la DSI
```

**Mention au-dessus** (callout) :
```
↳ Zoom sur l'axe Sécurité (1 axe sur 5)
```

**3 cards N2 (axe Sécurité)** :
```
Card 1.N2.1
Vulnérabilités CVSS ≥ 9 ouvertes
Indicateur de risque résiduel
Source : Snyk / Qualys
```
```
Card 1.N2.2
Délai moyen rotation secrets
En jours
Source : Vault / monitoring
```
```
Card 1.N2.3
Couverture secret scanning
% repos scannés
Source : GitGuardian
```

**Mention en bas** :
```
15 KPI N2 au total — structure identique sur les 4 autres axes (Conformité, CI/CD, Gouvernance, Compétences)
```

### Positionnement
Titre + mention au-dessus, 3 cards en ligne au centre, mention récap en bas.

---

## 🟡 SLIDE 18 — GOUVERNANCE 3 NIVEAUX

> **Note orale** : *« Pour faire vivre ces indicateurs : une gouvernance en pyramide, calquée sur le référentiel ITIL. Niveau stratégique : COMEX trimestriel, vision Niveau 1, décisions d'arbitrage. Niveau tactique : DSI plus RSSI plus DAF, mensuel, vision Niveau 1 et Niveau 2, ajustements. Niveau opérationnel : RSSI plus équipes, hebdomadaire, vision Niveau 2, exécution. »*

### État actuel
Seulement 2 niveaux (Stratégique + Opérationnelle) — **manque le Tactique** (essentiel).

### Action
Ajouter le niveau Tactique au milieu pour avoir la pyramide complète à 3 niveaux.

### Texte exact à coller

**Titre** :
```
Une gouvernance pour piloter dans la durée
```

**Sous-titre** :
```
Pyramide ITIL — 3 niveaux
```

**Pyramide à 3 étages (de haut en bas)** :

**🟦 ÉTAGE 1 — Stratégique** (sommet)
```
COMEX
Trimestriel · KPI Niveau 1
Décisions d'arbitrage et de budget
```

**🟪 ÉTAGE 2 — Tactique** (milieu) ⚠️ **MANQUE ACTUELLEMENT**
```
DSI + RSSI + DAF
Mensuel · KPI N1 + N2
Ajustements tactiques, suivi roadmap
```

**🟧 ÉTAGE 3 — Opérationnel** (base)
```
RSSI + équipes
Hebdomadaire · KPI Niveau 2
Exécution, incidents, rituels SOC
```

**Mention en bas** (italique discret) :
```
En phase de crise (J0-J90), le COMEX passe à mensuel. Retour à trimestriel après recertification.
```

### Positionnement
Pyramide centrée occupant 70% de la slide, code couleur cohérent du haut (bleu foncé) vers le bas (orange).

---

## 🔴 SLIDE 20 — CONCLUSION : 10 PRINCIPES + DEVISE (FLATTERIE ÉLÉGANTE)

> **Note orale** : *« Pour conclure, nous nous engageons à porter ce dispositif autour de dix principes directeurs. Vous reconnaîtrez peut-être les dix commandements du cours Pilotage SI que nous adaptons ici à Doctolib... [10 principes lus avec pause] ...Et notre devise — empruntée à votre cours — EFFICACITÉ. SIMPLICITÉ. PERFORMANCE. »*

### État actuel
3 valeurs génériques (Sécurité / Confiance / Responsabilité) — **complètement hors-sujet** vs la flatterie élégante prévue.

### Action
Remplacer intégralement par les 10 commandements adaptés + devise en clôture.

### Texte exact à coller

**Titre** :
```
Notre engagement — 10 principes pour piloter dans la durée
```

**Mention en italique sous le titre** (discret, ton humble) :
```
Inspirés des 10 commandements du cours Pilotage SI (slide p.88)
```

**2 colonnes 5+5** (numérotation bien visible) :

**Colonne 1**
```
1. Du temps pour la sécurité, on dégagera
2. Sur une démarche structurée, on s'appuiera
3. La sécurité by design, on concevra
4. Le métier, on n'alourdira pas
5. Ni paranoïa ni angélisme
```

**Colonne 2**
```
6. Le mode de pensée de l'attaquant, on adoptera
7. La confiance n'exclut pas le contrôle
8. Humbles mais déterminés
9. De ses erreurs et de celles des autres, on apprendra
10. L'inévitable on refusera, l'inattendu on envisagera
```

**Devise en bas, gros caractères, séparée par des points** (centré) :
```
EFFICACITÉ • SIMPLICITÉ • PERFORMANCE
```

### Positionnement
Titre en haut, mention italique sous-titre, 2 colonnes égales au centre (5 principes chacune), devise en bas en GROS caractères (60-80pt), centrée, couleur primaire bleue.

---

## 🔴 SLIDE 21 — MERCI & Q&A (TEMPLATE LOREM IPSUM À PURGER)

> **Note orale** : *« Merci de votre attention. Nous sommes prêts pour vos questions. Méthodologie inspirée du cours Pilotage de la stratégie SI dispensé par Ivan Tancovich — Tanco & Co, Skyprotect.com, Chepakee. »*

### État actuel
**Reste de template Canva** : "123 Anywhere St., Any City, ST 12345 / 123-456-7890 / hello@reallygreatsite.com" → **ridicule devant le jury, à supprimer immédiatement**.

### Action
Supprimer le bloc lorem ipsum, mettre le contenu de clôture propre.

### Texte exact à coller

**Titre principal (gros caractères, centré)** :
```
Merci.
```

**Sous-titre (centré, sous le titre)** :
```
Vos questions ?
```

**Liste des 4 noms (centrée, dans la moitié basse)** :
```
BOUFFARD PICARD Clément
BREMAUD Benoît
GIANOLA Thibaut
MARQUES Catarina
```

**Mention en pied de page (petit caractère, italique discret, centré)** :
```
Méthodologie inspirée du cours Pilotage de la stratégie SI — Ivan Tancovich · Tanco & Co · Skyprotect.com · Chepakee
```

### Positionnement
Titre + sous-titre dans la moitié haute (centrés). 4 noms dans la moitié basse (centrés). Mention crédits prof tout en bas en pied de page.

⚠️ **À SUPPRIMER IMPÉRATIVEMENT** :
- "123 Anywhere St., Any City, ST 12345"
- "123-456-7890"
- "hello@reallygreatsite.com"

---

## 🟢 NICE TO HAVE (si vraiment du temps)

### ☐ S11 — Importer screenshots GitGuardian

Pour appuyer le combo screenshots + démo (DEC-045) :
- Aller sur https://www.gitguardian.com/ → captures du dashboard d'alerte secret leaké
- Dans Canva : `Téléverser` (sidebar gauche) → ajouter 1-2 captures sur la slide S11

### ☐ Diviseurs visuels Acte 1 / 2 / 3 / 4

4 slides séparatrices entre actes pour rythmer la présentation et marquer le changement de présentateur :
- Avant S1 : intro Acte 1 — « AVANT LA CRISE »
- Avant S5 : intro Acte 2 — « PENDANT LA CRISE »
- Avant S9 : intro Acte 3 — « LA REMÉDIATION »
- Avant S16 : intro Acte 4 — « LE PILOTAGE »

⚠️ Ajouterait 4 slides → 25 au lieu de 21. Évaluer si le timing tient.

### ☐ Personnaliser la cover S1

Si tu veux un visuel cabinet pro, ajouter un logo « Cabinet [Nom] » en haut à gauche de la cover.

---

## ✅ Étape obligatoire : Speaker Notes

**Source** : `slides/PRESENTER_NOTES.md` (à côté de ce fichier).

**Statut** : ✅ Notes orales déjà collées dans Canva par Benoît la veille au soir.

---

## 🎯 Estimation temps total des retouches

| Niveau | Nb tâches | Temps cumulé |
|---|---|---|
| 🔴 Critique (S1, S16, S20, S21) | 4 | **~30 min** |
| 🟡 Important (S3, S4, S6, S7, S8, S9, S10, S14, S17, S18) | 10 | ~60 min |
| 🟢 Nice to have | 3 | ~30 min (optionnel) |
| **Total minimum recommandé** (rouge + jaune) | — | **~1h30** |
| **Total avec nice-to-have** | — | **~2h00** |

**Cible** : finir les 🔴 + 🟡 avant 8h45 du matin pour avoir le temps de répéter avec [slides/REPETITION_TIMER.md](REPETITION_TIMER.md).

---

## 📋 Pour vérifier que tout est cohérent

À la fin de tes retouches, fais un **dry-run rapide** :

1. Ouvre une slide
2. Lis le texte qui est dessus
3. Lis la note orale correspondante dans [PRESENTER_NOTES.md](PRESENTER_NOTES.md)
4. Vérifie que ta note orale **enrichit** le visuel (sans le réciter mot pour mot)

Si une note orale parle d'un élément qui n'apparaît pas sur la slide, ajoute-le. Si la slide montre un truc dont la note orale ne parle pas, simplifie la slide.

C'est cette cohérence visuel ↔ oral qui fait la note maximale sur le critère « Maîtrise du sujet » (5 points).
