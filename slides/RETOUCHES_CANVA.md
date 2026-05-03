# Retouches manuelles dans Canva

> **Deck Canva** : https://www.canva.com/d/vT6CJJ5zyEDt2e5
> **Design ID** : `DAHIpQu7ME4`
>
> Le générateur Canva a produit la structure générale en suivant notre brief, mais certaines slides demandent un ajustement manuel — surtout les 3 slides critiques (S16 dashboard, S20 commandements, S21 template à purger).
> Travailler dans l'ordre 🔴 → 🟡 → 🟢. Cocher au fur et à mesure.

---

## 🔴 CRITIQUE — à faire absolument

### ☐ S16 — Tableau de bord stratégique COMEX (cœur du sujet)

**État actuel** : juste 3 chiffres flottants (10 KPI / 85% / 4M€).
**Objectif** : maquette dashboard avec **10 cards KPI**, jauges, sparklines, codes couleur 🟢🟠🔴.

**Contenu à mettre** (référence : `docs/KPI_LIST.md`) :

| Axe | KPI | J+30 | J+90 | J+365 | Couleur cible |
|---|---|---|---|---|---|
| Sécurité | 1.1 Secrets en clair | 0 | 0 | 0 | 🟢 |
| Sécurité | 1.2 MTTR critique | <24h | <8h | <4h | 🟢 |
| CI/CD | 2.1 % pipelines scan bloquant | 60% | 95% | 100% | 🟠 |
| CI/CD | 2.2 Fréquence release | 1/sem | 2/sem | Continu | 🟠 |
| Conformité | 3.1 % contrôles ISO conformes | 60% | 85% | 100% | 🟠 |
| Conformité | 3.2 NC majeures résiduelles | <10 | <3 | 0 | 🔴 |
| Gouvernance | 4.1 Uptime SLA | 99.5% | 99.9% | 99.95% | 🟢 |
| Gouvernance | 4.2 % roadmap complétée | 30% | 80% | 100% | 🟠 |
| Compétences | 5.1 Taux clic phishing | <30% | <15% | <5% | 🟠 |
| Compétences | 5.2 % équipe IT formée | 50% | 90% | 100% | 🟠 |

**Astuce Canva** : utiliser le bloc « Charts » pour les jauges semi-circulaires, ou copier/coller un template « Dashboard » de la bibliothèque Canva et adapter les libellés.

---

### ☐ S20 — 10 principes directeurs (flatterie élégante prof)

**État actuel** : 3 valeurs génériques (Sécurité / Confiance / Responsabilité).
**Objectif** : afficher les **10 commandements** du cours Tancovich + devise de fermeture.

**Contenu à mettre** (présentation type liste numérotée 2 colonnes 5+5) :

```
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
```

**Devise en bas, gros caractères, séparée par des points** :
```
EFFICACITÉ • SIMPLICITÉ • PERFORMANCE
```

---

### ☐ S21 — Merci & Q&A (template lorem ipsum à purger)

**État actuel** : "123 Anywhere St., Any City, ST 12345" / "123-456-7890" / "hello@reallygreatsite.com" → **à supprimer immédiatement**.
**Objectif** : slide propre.

**Contenu à mettre** :

- Titre : « Merci. »
- Sous-titre : « Vos questions ? »
- 4 noms de l'équipe (déjà présents dans la cover S1)
- Mention finale en pied de page, petit caractère :
  > « Méthodologie inspirée du cours Pilotage de la stratégie SI — Ivan Tancovich · Tanco & Co · Skyprotect.com · Chepakee »

---

## 🟡 IMPORTANT — à faire si tu as le temps

### ☐ S1 — Cover

Ajouter sous-titre : « Stratégie d'avant-vente — Cabinet de conseil DSI/cybersécurité ».

### ☐ S3 — Doctolib & enjeux santé

Étoffer (actuellement trop court). Ajouter :
- 300 000+ professionnels de santé
- RGPD article 9 (catégorie ultra-sensible)
- HDS obligatoire
- Disponibilité = enjeu vital

### ☐ S4 — DSI Doctolib avant la crise

Détailler les fragilités :
- Déploiements SSH manuels sur VM
- Scripts non versionnés
- Pas de scan sécurité bloquant en pipeline
- Absence de rotation systématique des secrets

### ☐ S6 — CQQCOQP

Restructurer en **tableau 7 colonnes** : Quoi / Qui / Où / Quand / Comment / Combien / Pourquoi. Réponses dans `docs/PLAN_PRESENTATION.md` slide 6.

### ☐ S7 — Cartographie risques

Ajouter une **grille 5×5** visuelle Probabilité × Gravité, avec le risque positionné en case (3, 5) → noté 6/8.

### ☐ S8 — Conséquences en cascade

Ajouter les conséquences manquantes :
- 🔴 Notification CNIL obligatoire (RGPD art. 33-34)
- 🟠 Fragilisation conformité HDS
- 🟠 Risque churn clients (cliniques, hôpitaux)
- 🟠 Risque réputationnel (presse santé)

### ☐ S9 — PDCA + 6 étapes

Reordonner la numérotation (actuellement 03, 04, 01, 02 — bizarre) → 01 PDCA, 02 Six étapes, 03 Évaluation, 04 Mise en œuvre.

### ☐ S10 — 5 axes + roadmap

Ajouter le visuel **3 vagues temporelles** (🚨 J+30 / ⚙️ J+90 / 🏛️ J+365) en complément des 5 axes hexagones.

### ☐ S14 — Conformité réglementaire

Ajouter les outils GRC : **Vanta** et **Drata**. Ajouter référentiel CNIL.

### ☐ S17 — Drill-down N2

Ajouter visuel détaillé sur l'**axe Sécurité** :
- 1.N2.1 Vulnérabilités CVSS≥9 ouvertes
- 1.N2.2 Délai moyen de rotation des secrets (jours)
- 1.N2.3 Couverture du secret scanning (% repos scannés)

Mention : « 15 KPI N2 au total — structure identique sur les 4 autres axes. »

### ☐ S18 — Gouvernance

Compléter avec le **niveau Tactique** (manque actuellement) :
- 🟦 Stratégique : COMEX trimestriel — N1
- 🟪 **Tactique : DSI + RSSI + DAF mensuel — N1+N2** (à ajouter)
- 🟧 Opérationnel : RSSI + équipes hebdomadaire — N2

---

## 🟢 NICE TO HAVE — si on a vraiment le temps

### ☐ Importer screenshots GitGuardian sur S11

Pour appuyer le combo screenshots+démo (DEC-045), uploader 1-2 captures GitGuardian (alerte sur token leaké, vue détail incident). Outil Canva : `Upload` → `Insert in design`.

### ☐ Diviseurs visuels Acte 1 / 2 / 3 / 4

Ajouter 4 slides séparatrices entre actes pour rythmer la présentation et marquer le changement de présentateur.
- Avant S1 : intro Acte 1
- Avant S5 : intro Acte 2
- Avant S9 : intro Acte 3
- Avant S16 : intro Acte 4

⚠️ Cela ajouterait 4 slides → on passerait à 25. À évaluer si le timing tient.

### ☐ Personnaliser la cover avec un logo cabinet fictif

Si tu veux un visuel plus pro, ajouter un logo simple « Cabinet [Nom] » en haut de S1.

---

## ✅ Speaker notes (notes orales) — étape obligatoire

**Source** : `slides/PRESENTER_NOTES.md` (à côté de ce fichier).

**Procédure** : pour chaque slide dans Canva :
1. Cliquer sur l'icône 💬 en bas de l'éditeur Canva (« Speaker Notes »)
2. Copier le bloc correspondant depuis `PRESENTER_NOTES.md`
3. Coller

⏱️ **Estimation** : 21 slides × 30 sec = **~10 min de copy-paste**.

---

## 🎯 Estimation temps total des retouches

| Niveau | Nb tâches | Temps |
|---|---|---|
| 🔴 Critique | 3 | ~45 min |
| 🟡 Important | 10 | ~60 min |
| 🟢 Nice to have | 3 | ~30 min (optionnel) |
| Speaker notes | 21 | ~10 min |
| **Total minimum** (rouge + notes) | — | **~55 min** |
| **Total recommandé** (rouge + jaune + notes) | — | **~2h** |
