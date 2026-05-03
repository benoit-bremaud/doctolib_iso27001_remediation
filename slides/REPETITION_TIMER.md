# Script de répétition chronométrée — Soutenance 4 mai 2026

> **Cible** : 20'00 ± 1 min. Tolérance par acte : ± 30 sec.
> **Méthode** : un membre tient le chronomètre, lit ce script à voix haute pendant la répétition pour sentir le rythme. Refaire 2 fois minimum (1 fois sans démo, 1 fois avec démo live).

---

## ⏱️ Vue d'ensemble (cibles cumulées)

| T | Événement | Durée slide | Cumul |
|---|---|---|---|
| 00:00 | Début — P1 démarre S1 Cover | 30s | 00:30 |
| 00:30 | S2 Phrase pivot | 50s | 01:20 |
| 01:20 | S3 Doctolib enjeux santé | 60s | 02:20 |
| 02:20 | S4 État DSI avant | 60s | 03:20 |
| 03:20 | **Transition P1 → P2** (« Je passe la parole à [P2] ») | 10s | 03:30 |
| 03:30 | **Acte 1 OK si on est ≤ 04:00** ✅ | — | — |
| 03:30 | P2 démarre S5 Le déclencheur | 60s | 04:30 |
| 04:30 | S6 CQQCOQP | 70s | 05:40 |
| 05:40 | S7 Cartographie risques ISO 27005 | 60s | 06:40 |
| 06:40 | S8 Conséquences en cascade | 60s | 07:40 |
| 07:40 | **Transition P2 → P3** | 10s | 07:50 |
| 07:50 | **Acte 2 OK si on est ≤ 08:30** ✅ | — | — |
| 07:50 | P3 démarre S9 Démarche PDCA + 6 étapes | 60s | 08:50 |
| 08:50 | S10 5 axes + 3 vagues | 70s | 10:00 |
| 10:00 | S11 Axe Sécurité + outils | 70s | 11:10 |
| 11:10 | **🔴 S12 DÉMO LIVE TruffleHog** (terminal plein écran) | 75s | 12:25 |
| 12:25 | S13 Axe CI/CD + outils | 60s | 13:25 |
| 13:25 | S14 Axe Conformité + outils | 60s | 14:25 |
| 14:25 | S15 Axes Gouvernance & Compétences | 60s | 15:25 |
| 15:25 | **Transition P3 → P4** | 10s | 15:35 |
| 15:35 | **Acte 3 OK si on est ≤ 16:00** ✅ (intègre ~75s de démo) | — | — |
| 15:35 | P4 démarre S16 Tableau de bord COMEX N1 ⭐ | 90s | 17:05 |
| 17:05 | S17 Drill-down N2 | 60s | 18:05 |
| 18:05 | S18 Gouvernance 3 niveaux | 60s | 19:05 |
| 19:05 | S19 Coûts ROI non-conformité | 75s | 20:20 |
| 20:20 | S20 10 commandements + devise ⭐ | 90s | **21:50** ⚠️ |
| 21:50 | S21 Merci & Q&A | 30s | **22:20** ⚠️ |

⚠️ **Attention timing** : avec la démo live, on dépasse de 2'20 le total cible 20:00. À compresser.

---

## ✂️ Si dépassement chronométré : que sacrifier

Ordre de coupe en cas de dépassement (à pré-décider) :

| Priorité | Slide | Gain | Risque |
|---|---|---|---|
| 1️⃣ | S15 Gouv+Compétences (passer à 30s au lieu de 60s) | -30s | Mineur (les axes 4-5 sont déjà couverts en S10) |
| 2️⃣ | S17 Drill-down N2 (passer à 30s au lieu de 60s) | -30s | Mineur (le N1 reste l'essentiel) |
| 3️⃣ | S14 Conformité (passer à 30s au lieu de 60s) | -30s | Mineur si on va vite sur les outils |
| 4️⃣ | S2 Phrase pivot (passer à 30s au lieu de 50s) | -20s | Faible (3 objectifs faciles à enchaîner) |
| 5️⃣ | S8 Conséquences (passer à 40s au lieu de 60s) | -20s | Faible (visuel domino évident) |

**Coupes cumulées max** : -2'10. Combiné à un débit normal sur S20 (75s au lieu de 90s) → **on atterrit à 19'45 / 20'00**, dans la tolérance.

⚠️ **Ne JAMAIS sacrifier** : S6 CQQCOQP (méthode du cours), S7 ISO 27005 (méthode du cours), S9 PDCA (méthode du cours), S12 démo, S16 dashboard (cœur du sujet), S20 10 commandements (flatterie élégante).

---

## 🎬 Protocole de répétition

### Round 1 — Sans démo live (cadrage rythme, ~17 min)

1. Tout le monde présent (en visio si nécessaire)
2. P1 démarre, chrono lancé
3. À chaque slide, vérifier la durée vs le tableau ci-dessus
4. Si une slide dépasse de >15s, le porte-chrono lève la main → on note et on reprend
5. **Sauter S12 démo** → le pilote dit juste « ici on lance la démo qui prend 75s »
6. Cible totale Round 1 (sans démo) : **18'45 → 19'15**

### Round 2 — Avec démo live (conditions réelles, ~20 min)

1. **Setup démo en amont** : terminal en plein écran sur la machine de présentation, police taille 18+, fond noir
2. Vérifier que `~/.local/bin/trufflehog --version` répond (cf. `demo/SETUP.md`)
3. Vérifier que les repos `demo/demo-leak-repo/` et `demo/demo-leak-deep/` existent (sinon `bash demo/setup-repos.sh`)
4. **Tester la commande à blanc une fois** avant le Round 2 : `trufflehog git file:///path/to/demo-leak-repo --no-update --no-verification`
5. Lancer le Round 2 complet
6. Cible totale Round 2 (avec démo) : **19'45 → 20'30**

---

## 🆘 Plan B : si la démo live plante en Round 2

P3 ne s'excuse pas, ne s'arrête pas. Phrase calme, on enchaîne :

> « Vous voyez le résultat sur les screenshots GitGuardian de la slide précédente — la détection est instantanée. On industrialise ça avec la CI/CD. »

Puis bascule immédiate sur S13. **Aucune mention du plantage.** Le filet GitGuardian de S11 a déjà raconté l'histoire visuellement (c'était précisément le point de DEC-009 v3).

---

## 🎙️ Tips oral pendant la répétition

- **Volume sonore** : forcer un peu, surtout les transitions entre actes (effet « passage de relais »)
- **Regard public** : 80% sur l'auditoire, 20% sur l'écran (jamais dos au jury)
- **Position** : le pilote se tient à côté de l'écran, pas devant
- **Silence** : 1 seconde de pause après les phrases-clés (10 commandements en S20 surtout)
- **Démo live** : P3 commente à voix haute ce qu'il fait (« je lance le scan, on attend 3 secondes, et voilà la détection »)
- **Conclusion S20** : ralentir, ton solennel sur la devise EFFICACITÉ-SIMPLICITÉ-PERFORMANCE

---

## ✅ Checklist pré-soutenance (à valider 30 min avant l'oral)

- [ ] PDF backup `slides/Pilotage_SI_Doctolib_v1.pdf` ouvert sur le téléphone d'un membre (au cas où Canva tombe)
- [ ] TruffleHog `--version` répond
- [ ] Les deux repos `demo-leak-*/` existent
- [ ] Dry-run démo principale OK
- [ ] Variante drill-down chargée mentalement par P3
- [ ] Vidéoprojecteur testé (résolution, contraste, couleurs)
- [ ] Notes orales chargées dans Canva (Speaker Notes)
- [ ] Distribution rôles P1/P2/P3/P4 confirmée
- [ ] Phrases de transition entre actes mémorisées
- [ ] Eau à proximité, téléphone en silencieux
