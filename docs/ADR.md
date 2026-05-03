# Journal des décisions (ADR — Architecture Decision Records)

> Format : DEC-XXX | Décision | Justification | Date | Statut

---

## DEC-001 v2 — Sujet général
- **Décision** : « Pilotage SI de crise : remédiation et reconquête ISO 27001 chez Doctolib »
- **Justification** : Le prof a élargi le sujet (cf. transcript 27/03 « choix vaste et libre »). Cette formulation récupère 100% du brainstorm cyber + intègre le tableau de bord (slide 88) + permet une démo (bonus points) + colle au scénario avant-vente recommandé.
- **Date** : 2026-05-03
- **Statut** : ✅ Validée

## DEC-002 — Taille du groupe
- **Décision** : 4 personnes
- **Date** : 2026-05-03
- **Statut** : ✅ Confirmée

## DEC-003 v2 — Membres équipe
- **Décision** : BOUFFARD PICARD Clément, BREMAUD Benoît, GIANOLA Thibaut, MARQUES Catarina
- **Date** : 2026-05-03
- **Statut** : ✅ Confirmée

## DEC-004 v2 — Stratégie de préparation
- **Décision** : Préparation 100% solo par Benoît ce soir 03/05 ; distribution des parties à l'équipe demain matin pour révision.
- **Justification** : Soutenance le 04/05, pas de temps pour itérations collectives. Benoît coordonne, l'équipe valide et révise.
- **Date** : 2026-05-03
- **Statut** : ✅ Validée

## DEC-005 — Horaire passage soutenance
- **Décision** : Inconnu → être prêts dès 8h45 (worst case).
- **Date** : 2026-05-03
- **Statut** : ✅ Stratégie validée

## DEC-009 v3 — Démo live (décision finale)
- **Décision** : Démo live de secret scanning insérée en **S11.5** (juste après l'axe Sécurité S11), 100% locale via **TruffleHog**, doublée de **screenshots GitGuardian** dans les slides comme filet visuel et preuve écosystème.
- **Outil principal** : TruffleHog (open source, scan local d'un repo piégé, pas de dépendance réseau).
- **Outil illustratif** : GitGuardian — screenshots intégrés à S11 pour l'effet UI léché côté COMEX.
- **Pilote** : P3 (continuité Acte 3, pas de passage de témoin micro/clavier).
- **Variante Q&A** : drill-down préparé en réserve (token GCP enfoui dans 5 commits) si question pointue sur la détection.
- **Backup en cas de crash** : screenshots déjà visibles, P3 dit « on a vu le résultat » et enchaîne S12. Aucune rupture narrative.
- **Justification** : Hybride A+C maximise la surface bonus (démo garantie + variante en réserve), narrativement cohérent (cause-effet immédiat avec l'axe Sécurité), risque crash négligeable grâce au double filet visuel.
- **Abandonné** : backup vidéo (le commanditaire n'est pas à l'aise avec la production vidéo, et le filet GitGuardian + position S11.5 rendent la vidéo redondante).
- **Date** : 2026-05-03
- **Statut** : ✅ Validée

## DEC-045 — Outils démo et écosystème secret scanning
- **Décision** : Couple **GitGuardian (UI screenshots) + TruffleHog (CLI live)** présenté côte à côte sur S11. Démontre que le cabinet maîtrise à la fois l'outil entreprise (GitGuardian) et l'outil dev open source (TruffleHog).
- **Justification** : Réponse implicite à une objection probable du COMEX (« vous prenez quoi ? »). Le cabinet montre qu'il choisit selon le contexte client, pas par dogme.
- **Date** : 2026-05-03
- **Statut** : ✅ Validée

## DEC-046 — Variante démo Q&A (drill-down)
- **Décision** : Préparer un **deuxième repo piégé** avec un token GCP enfoui dans 5 commits (Vs. AWS plat dans le repo principal). Activable seulement si question jury sur « est-ce que ça marche aussi sur des cas plus tordus ? ».
- **Justification** : Réponse vivante > réponse verbale. Effet décuplé si déclenché.
- **Date** : 2026-05-03
- **Statut** : ✅ Validée

## DEC-047 — Deck Canva matérialisé (variante B)
- **Décision** : Génération du deck via **MCP Canva `generate-design` en mode `comprehensive`** sur un brief blindé (21 slides, 4 actes, palette bleu Doctolib + accents rouges crise). 4 candidats retournés ; matérialisation du **candidat B** (`dg-b9d132af-c273-420d-a222-5260e8879518`, 21 slides pile poil, style préféré du commanditaire).
- **Design ID** : `DAHIpQu7ME4`
- **Lien d'édition** : https://www.canva.com/d/vT6CJJ5zyEDt2e5
- **Job de génération** : `81c3aa68-6564-4540-8ed8-aeba697dc63b`
- **Abandonné** : reprise du Canva existant de la collègue (design `DAHIobehZq4`, « Stratégie Digitale », 13 pages) — 30% de couverture, restes de template `borcelle / centre hospitalier` non purgés, lorem ipsum « Dr. Pierre Chapelle 1956 », sommaire hôpital générique hors-sujet. Verdict : refonte plus longue qu'une nouvelle génération.
- **Date** : 2026-05-03
- **Statut** : ✅ Validée

## DEC-048 — Livrables résiduels manuels documentés
- **Décision** : Le générateur Canva ayant produit la **structure générale fidèle au brief** mais **3 slides critiques à compléter manuellement** (S16 maquette dashboard, S20 10 commandements, S21 template lorem ipsum à purger) plus ~10 slides à étoffer, et l'API ne permettant pas l'écriture des presenter notes via MCP, **trois fichiers de livrables résiduels sont produits** dans `slides/` pour piloter la finalisation manuelle :
  - `slides/PRESENTER_NOTES.md` — 21 notes orales détaillées prêtes à coller dans Canva (~10 min copy-paste)
  - `slides/RETOUCHES_CANVA.md` — checklist priorisée 🔴/🟡/🟢 des retouches (estimation min 55 min, recommandé 2h)
  - `slides/REPARTITION_ROLES.md` — mapping P1/P2/P3/P4 + checklist par personne + protocole répétition chronométrée
- **Justification** : transparence sur les limites de la génération automatique + handoff opérationnel pour l'équipe demain matin. Évite que les retouches soient improvisées.
- **Date** : 2026-05-03
- **Statut** : ✅ Validée

## DEC-049 — Tokens de démo au format strict pseudo-aléatoire
- **Décision** : Les tokens piégés des repos `demo/demo-leak-repo` et `demo/demo-leak-deep` sont des **chaînes pseudo-aléatoires respectant strictement le format AWS / GCP** mais n'existant dans aucun système réel. Commande TruffleHog : `--no-verification` obligatoire pour afficher les détections en mode unverified.
- **Tokens utilisés** : AWS `AKIA2QXMGJW7FZK4LRTH` + secret 40 chars base64 random ; GCP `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`.
- **Découverte critique pendant les tests** : les tentatives précédentes ont échoué silencieusement — d'abord avec un préfixe `FAKE_` qui cassait le pattern strict, puis avec les exemples canoniques d'AWS (`AKIAIOSFODNN7EXAMPLE`) et Google qui sont **dans les deny lists anti-faux-positifs** de tous les détecteurs. Sans ce fix, la démo aurait affiché `0 secrets found` devant le jury.
- **Validation** : dry-run effectué le 2026-05-04 00:14 → TruffleHog 3.95.2 détecte le token AWS en 25 ms (`Found unverified result`) et le token GCP en 25 ms (classifié `GoogleGeminiAPIKey`).
- **Date** : 2026-05-04
- **Statut** : ✅ Validée

## DEC-050 — PDF backup local + protocole de répétition chronométrée
- **Décision** : Pour réduire le risque jour J, **deux artefacts opérationnels supplémentaires** :
  - `slides/Pilotage_SI_Doctolib_v1.pdf` — export PDF du deck Canva exporté via MCP `export-design`, persisté localement (~9.3 MB). Ouvrable depuis n'importe quel téléphone si Canva tombe.
  - `slides/REPETITION_TIMER.md` — script de répétition chronométrée minute par minute (cibles cumulées, transitions explicites, plan B en cas de crash démo, ordre de coupe en cas de dépassement).
- **Justification** : la soutenance est dans <12h. Toute redondance qui réduit le stress vaut le coût marginal.
- **Date** : 2026-05-04
- **Statut** : ✅ Validée

## DEC-051 — Visibilité repo GitHub : public (exception assumée à Private-First)
- **Décision** : Le repo `github.com/benoit-bremaud/doctolib_iso27001_remediation` est **public**, en exception assumée à la règle « Private-First » de `~/.claude/CLAUDE.md`.
- **Justification** : exercice école, contenu purement pédagogique (stratégie cabinet conseil fictif sur Doctolib fictif), aucune donnée sensible réelle. Bénéfice secondaire : portfolio public pour Benoît + partage possible avec d'autres groupes M1.
- **Risque résiduel évalué** :
  - Faux tokens AWS/GCP de démo (`AKIA2QXMGJW7FZK4LRTH` etc.) : **format-valide mais pseudo-random, n'existent dans aucun système réel**. GitHub Secret Scanning peut alerter dessus → marquer « Used in tests » dans le dashboard Security pour résoudre.
  - Aucune secret réel, aucune donnée client réelle, aucune dépendance industrielle dans le repo.
- **Action de suivi** : vérifier après push https://github.com/benoit-bremaud/doctolib_iso27001_remediation/security et acquitter les alertes Secret Scanning si elles apparaissent.
- **Date** : 2026-05-04
- **Statut** : ✅ Validée

## DEC-011 — Entreprise fictive
- **Décision** : Doctolib
- **Justification** : Brainstorm 27/03 déjà autour, secteur santé = enjeux maximaux (HDS + RGPD + ISO 27001), public connu.
- **Date** : 2026-05-03
- **Statut** : ✅ Validée

## DEC-012 — Posture narrative
- **Décision** : Cabinet de conseil DSI/cybersécurité en avant-vente
- **Justification** : Recommandation explicite du prof (transcript 27/03) : « scénariser : équipe d'ingénieurs avant-vente chez un client pour proposer une solution » avec rôles commerce/technique/démo.
- **Date** : 2026-05-03
- **Statut** : ✅ Validée

## DEC-013 — Public cible fictif
- **Décision** : COMEX Doctolib (DG, DSI, RSSI, DAF, DPO, parfois DRH)
- **Justification** : Une crise ISO 27001 mobilise tout le COMEX, pas que la DSI. Argument fort en Q&A : « les KPI répondent aux préoccupations de chaque membre du COMEX ».
- **Date** : 2026-05-03
- **Statut** : ✅ Validée

## DEC-014 — Périmètre fonctionnel SI
- **Décision** : Chaîne CI/CD + production + sécurité (pas RH/compta)
- **Justification** : Périmètre intermédiaire — assez large pour montrer maturité, assez focalisé pour tenir en 20 min.
- **Date** : 2026-05-03
- **Statut** : ✅ Validée

## DEC-015 — Référentiels normatifs obligatoires
- **Décision** : ISO 27001, HDS, RGPD, ITIL
- **Justification** : ISO 27001 = fil rouge (perte de certif). HDS = obligatoire santé. RGPD = données perso. ITIL = gouvernance services. Couvre 4 référentiels du cours.
- **Date** : 2026-05-03
- **Statut** : ✅ Validée

## DEC-016 — Niveau technique présentation
- **Décision** : Technique mais accessible + démo très technique
- **Justification** : COMEX comprend plusieurs profils (DG vs RSSI). Vulgarisation pour le DG, technicité visible dans la démo pour le RSSI.
- **Date** : 2026-05-03
- **Statut** : ✅ Validée

## DEC-017 — Élément déclencheur scénario
- **Décision** : Pentest annuel ISO 27001 → tokens prod découverts sur dark web
- **Date** : 2026-05-03
- **Statut** : ✅ Validée

## DEC-018 — Structure storytelling
- **Décision** : 3 actes — Avant / Pendant / Après crise
- **Date** : 2026-05-03
- **Statut** : ✅ Validée

## DEC-019 — Hook ouverture
- **Décision** : Mise en situation : « 8h du matin, la DSI Doctolib reçoit ce mail... »
- **Date** : 2026-05-03
- **Statut** : ✅ Validée

## DEC-020 — Repository de travail
- **Décision** : Repo local Git à `/home/vev/Documents/03_school/ynov/M1/pilotage_strategie_si` ; GitHub différé (l'équipe sera ajoutée plus tard manuellement).
- **Date** : 2026-05-03
- **Statut** : ✅ Validée

## DEC-021 — Nombre d'axes stratégiques
- **Décision** : 5 axes (Sécurité, CI/CD, Conformité, Gouvernance, Compétences)
- **Justification** : Couvre les 8 objectifs pédagogiques du cours, dont l'objectif #7 « compétences équipe » que le brainstorm initial avait omis.
- **Date** : 2026-05-03
- **Statut** : ✅ Validée

## DEC-022 — Roadmap temporelle
- **Décision** : 3 vagues — Urgence J0-J30 / Court terme J30-J90 / Long terme J90-J365
- **Justification** : Visuel COMEX, montre maîtrise du tempo de crise.
- **Date** : 2026-05-03
- **Statut** : ✅ Validée

## DEC-023 — Granularité tableau de bord
- **Décision** : Niveau 1 stratégique (vue COMEX, ~10 KPI) en slide hero + Niveau 2 tactique (~30 KPI) en drill-down mentionné
- **Justification** : Démontre la maîtrise de la pyramide de pilotage du cours (slide 54).
- **Date** : 2026-05-03
- **Statut** : ✅ Validée

## DEC-024 — Méthodes/outils du cours à mentionner
- **Décision** : PDCA / Roue de Deming + CQQCOQP + Grille ISO/IEC 27005 + EBIOS / MEHARI
- **Justification** : Coche un maximum de cases pédagogiques. Demande maîtrise solide pour Q&A.
- **Date** : 2026-05-03
- **Statut** : ✅ Validée

## DEC-025 — Articulation axes ↔ tableau de bord
- **Décision** : Cohérence 1:1 — les 5 axes stratégiques deviennent les 5 grandes familles d'indicateurs du dashboard.
- **Justification** : Le jury voit le fil immédiatement. Lisibilité maximale.
- **Date** : 2026-05-03
- **Statut** : ✅ Validée (auto-validation Q2.5 par défaut)

## DEC-026 — Mention du rôle RSSI
- **Décision** : Oui — le RSSI Doctolib est cité comme commanditaire de la mission du cabinet.
- **Justification** : Le cours dédie 2 slides au RSSI (p.36-37). Cite la fonction = flatte le prof + crédibilise.
- **Date** : 2026-05-03
- **Statut** : ✅ Validée (auto-validation Q2.8 par défaut)

## DEC-027 — Livrables phares par axe
- **Décision** :
  - Axe 1 (Sécurité) : Playbook fuite de secrets + rotation Vault
  - Axe 2 (CI/CD) : Pipelines GitHub Actions avec SAST/DAST/secret scanning + quality gate bloquant
  - Axe 3 (Conformité) : Plan ISO 27001 + dossier HDS + registre RGPD
  - Axe 4 (Gouvernance) : Tableau de bord stratégique + comité de pilotage mensuel
  - Axe 5 (Compétences) : Programme formation cyber + campagne phishing simulé
- **Date** : 2026-05-03
- **Statut** : ✅ Validée (auto-validation Q2.4 par défaut)

## DEC-028 — Nombre de KPI N1
- **Décision** : 2 KPI par axe (1 résultat + 1 activité) → 10 KPI N1 total
- **Date** : 2026-05-03
- **Statut** : ✅ Validée

## DEC-029 — Format des cibles
- **Décision** : Mixte intelligent (% + valeurs absolues)
- **Date** : 2026-05-03
- **Statut** : ✅ Validée

## DEC-030 — Horizons temporels
- **Décision** : 3 horizons J+30 / J+90 / J+365 (alignés sur les 3 vagues)
- **Date** : 2026-05-03
- **Statut** : ✅ Validée

## DEC-031 — Convention seuils visuels
- **Décision** : Hybride — vert ≥95% / orange 70-95% / rouge <70% + dérogations sur KPI critiques
- **Date** : 2026-05-03
- **Statut** : ✅ Validée

## DEC-032 — Liste des 10 KPI N1
- **Décision** : Validée telle que proposée (cf. docs/KPI_LIST.md)
- **Date** : 2026-05-03
- **Statut** : ✅ Validée

## DEC-033 — KPI N2
- **Décision** : 15 KPI N2 (3 par axe), listés sans cibles chiffrées
- **Date** : 2026-05-03
- **Statut** : ✅ Validée

## DEC-034 — Format visuel KPI
- **Décision** : Cartes KPI + jauges + sparklines
- **Date** : 2026-05-03
- **Statut** : ✅ Validée

## DEC-035 — Source données par KPI
- **Décision** : Badge discret sous chaque KPI indiquant l'outil source
- **Date** : 2026-05-03
- **Statut** : ✅ Validée

## DEC-036 — Sourcing KPI/outils hors cours
- **Décision** : Citer les référentiels industrie (DORA, ANSSI, CNIL, OWASP, NIST CSF)
- **Justification** : Cadre = cours, application = bonnes pratiques métier reconnues
- **Date** : 2026-05-03
- **Statut** : ✅ Validée

## DEC-037 — Présentation outils techniques
- **Décision** : Outils présentés comme exemples du marché, non prescriptifs
- **Date** : 2026-05-03
- **Statut** : ✅ Validée

## DEC-038 — Justification cibles chiffrées
- **Décision** : Cibles présentées comme « benchmark cabinet conseil + référentiels industrie »
- **Date** : 2026-05-03
- **Statut** : ✅ Validée

## DEC-039 — Flatterie élégante prof Tancovich
- **Décision** : Intégrer dans la présentation :
  - Reprise des **10 commandements du cours** (slide p.88) en conclusion (adaptés à Doctolib)
  - **Devise EFFICACITÉ – SIMPLICITÉ – PERFORMANCE** (slide p.89) en fermeture
  - Mention **Tanco & Co + Skyprotect.com + Chepakee** dans les crédits
  - Cours cité explicitement comme source méthodologique
  - Méthodes du cours : CQQCOQP, PDCA, méthode 6 étapes, ISO 27005, EBIOS/MEHARI, OPEX/CAPEX, ITIL
- **Date** : 2026-05-03
- **Statut** : ✅ Validée

## DEC-040 — Format présentation outils
- **Décision** : Écosystème outils intégré dans chaque slide « Axe X » (au lieu de slides séparées) pour gain de temps
- **Date** : 2026-05-03
- **Statut** : ✅ Validée

## DEC-041 — Format coûts
- **Décision** : Fourchettes annuelles par axe + slide dédiée « coût de la non-conformité »
- **Date** : 2026-05-03
- **Statut** : ✅ Validée

## DEC-042 — Gouvernance 3 niveaux
- **Décision** : Pyramide opérationnel (hebdo) → tactique (mensuel) → stratégique (trimestriel COMEX)
- **Référentiel** : ITIL gouvernance services
- **Date** : 2026-05-03
- **Statut** : ✅ Validée

## DEC-043 — Plan de formation 3 niveaux
- **Décision** : Sensibilisation TOUS / Formation cyber DevSecOps équipes IT / Certif individuelles RSSI+leads + phishing simulé trimestriel
- **Date** : 2026-05-03
- **Statut** : ✅ Validée

## DEC-044 — Plan détaillé de présentation
- **Décision** : 20 slides en 4 actes, 5 min/personne, voir docs/PLAN_PRESENTATION.md
- **Date** : 2026-05-03
- **Statut** : ✅ Validée par construction (à confirmer en relecture finale)
