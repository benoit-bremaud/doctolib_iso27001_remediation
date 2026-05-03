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

## DEC-009 v2 — Démo live
- **Décision** : Tentative de démo live ce soir si temps, sinon backup vidéo enregistrée 30s-1min.
- **Justification** : Démo = points bonus implicites (cf. transcript prof). Backup vidéo = filet de sécurité contre les soucis wifi/projecteur.
- **Date** : 2026-05-03
- **Statut** : 🔵 Décision finale en fin de prépa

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
