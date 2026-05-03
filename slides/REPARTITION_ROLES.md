# Répartition des rôles — Soutenance 4 mai 2026

> **Format** : 4 personnes × 5 min = 20 min. Slides 1-21 (21 slides).
> **Mapping ci-dessous = proposition** à valider demain matin avec l'équipe selon affinité de chacun.

---

## 🎬 Plan d'ensemble

| Personne | Acte | Slides | Durée cible | Rôle / posture |
|---|---|---|---|---|
| **P1** | Acte 1 — AVANT la crise | S1 → S4 | 4'30 | Aisé à l'oral, posture commerciale, ouverture |
| **P2** | Acte 2 — PENDANT la crise | S5 → S8 | 4'30 | Calme, factuel, profil cyber/risques |
| **P3** | Acte 3 — APRÈS — stratégie | S9 → S15 + DÉMO LIVE S12 | 6'30 | Pédagogue, structuré, à l'aise techniquement |
| **P4** | Acte 4 — PILOTAGE & TdB | S16 → S21 | 4'30 | Senior, à l'aise avec data + clôture |

⏱️ **Total** : 20'00 ± 1 min.

---

## 🎯 Suggestion de mapping par profil

> À ajuster demain matin avec l'équipe — chacun se positionne selon son aisance et ses préférences.

| Personne | Profil suggéré | Acte recommandé | Pourquoi |
|---|---|---|---|
| BOUFFARD PICARD Clément | TBD | TBD | À définir en équipe |
| BREMAUD Benoît | Coordination + contenu | À choisir parmi P3 ou P4 | A préparé tout le contenu, donc maîtrise les détails |
| GIANOLA Thibaut | TBD | TBD | À définir en équipe |
| MARQUES Catarina | TBD | TBD | À définir en équipe |

**Conseil** : laisser P3 (acte 3 + démo live) au profil le plus à l'aise techniquement, car c'est lui/elle qui pilote la démo TruffleHog en direct.

---

## 📋 Checklist par personne

### P1 — Acte 1 (S1 → S4)

- [ ] Mémoriser la phrase d'ouverture (S1)
- [ ] Connaître les 3 objectifs (sortir / reconquérir / pérenniser) — S2
- [ ] Maîtriser les chiffres santé Doctolib (80M patients, 300k pros) — S3
- [ ] Comprendre les fragilités SI listées (SSH manuels, scripts non versionnés) — S4
- [ ] Préparer la transition vers P2 : « Je passe la parole à [nom] pour le diagnostic de la crise »

### P2 — Acte 2 (S5 → S8)

- [ ] Maîtriser le hook narratif « 8h00 — un mail change tout » — S5
- [ ] Connaître la grille **CQQCOQP** (méthode du cours) — S6
- [ ] Maîtriser la grille **ISO/IEC 27005** (5×5, position du risque 6/8) — S7
- [ ] Connaître les 4 conséquences en cascade (perte ISO, CNIL, HDS, churn) — S8
- [ ] Préparer la transition : « [nom] va vous présenter notre stratégie de remédiation »

### P3 — Acte 3 (S9 → S15) + DÉMO LIVE (S12)

- [ ] Maîtriser **PDCA + 6 étapes** (cours) — S9
- [ ] Connaître les **5 axes** + **3 vagues** par cœur — S10
- [ ] Maîtriser les outils par axe (DEC-040) — S11, S13, S14, S15
- [ ] **CRITIQUE — répéter la démo TruffleHog 3 fois ce soir** : commande dans `demo/SETUP.md`. Vérifier que TruffleHog est installé sur la machine de présentation.
- [ ] Préparer la **variante drill-down** (DEC-046) en réserve pour Q&A : repo `demo/demo-leak-deep/`
- [ ] Préparer le backup en cas de crash démo : « on a vu le résultat sur les screenshots, on enchaîne »
- [ ] Préparer la transition : « [nom] va vous présenter notre tableau de bord stratégique »

### P4 — Acte 4 (S16 → S21)

- [ ] **CRITIQUE — maîtriser le tableau de bord N1** (10 KPI) — S16. C'est LE clou du spectacle.
- [ ] Connaître les 15 KPI N2 (sans tous les réciter) — S17
- [ ] Maîtriser la pyramide gouvernance 3 niveaux (op/tac/strat) — S18
- [ ] Connaître les chiffres coûts (500k-1.2M€/an, RGPD 4% CA, fuite 4M€) — S19
- [ ] **CRITIQUE — réciter les 10 commandements adaptés** + devise EFFICACITÉ-SIMPLICITÉ-PERFORMANCE — S20. Pas de lecture mécanique : pause après chaque, ton solennel sur la devise.
- [ ] Clôturer proprement S21 : merci + crédits prof Tancovich

---

## 🛡️ Q&A : qui répond à quoi ?

> Référence détaillée : `docs/QA_JURY.md` (28 questions anticipées).

| Profil de question | Réponds en priorité | Backup |
|---|---|---|
| Sujet / scénario | P1 (intro) | P3 |
| Méthodologie / cours | P3 (stratégie) | P1 |
| Crise / diagnostic / risques | P2 (diagnostic) | P3 |
| KPI / dashboard / outils | P4 (TdB) | P3 |
| Coûts / ROI / DAF | P4 (TdB) | P1 |
| Conformité / ISO / HDS / RGPD | P3 ou P2 | P4 |
| Démo live / secret scanning | P3 (qui a piloté) | P2 |

**Trigger drill-down démo (DEC-046)** : si Q22 ou Q28 du `QA_JURY.md` est posée, P3 enchaîne avec la variante drill-down sur `demo/demo-leak-deep`.

---

## ⏱️ Répétition chronométrée — ce soir ou demain matin

**Procédure** :
1. Tout le monde présent (en visio si nécessaire)
2. Chronométrer chaque acte indépendamment
3. Si un acte dépasse de 30 sec → identifier la slide à compresser
4. Faire un **2e passage chronométré** complet end-to-end
5. Tester la démo live S12 dans les conditions réelles (terminal plein écran + projecteur si dispo)
6. Vérifier les transitions entre actes (ne pas casser le rythme)

**Cible** : 19'30 → 20'30 max. Si on déborde, sacrifier en priorité S15 puis S17.
