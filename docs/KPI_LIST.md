# Liste des KPI — Tableau de bord pilotage SI Doctolib

> 10 KPI Niveau 1 (vue COMEX, slide hero) + 15 KPI Niveau 2 (drill-down tactique)

---

## 🟦 Niveau 1 — KPI Stratégiques (10 KPI, vue COMEX)

### 🛡️ Axe 1 — Sécurité & gestion des risques

| ID | KPI | Type | J+30 | J+90 | J+365 | Seuils | Source |
|---|---|---|---|---|---|---|---|
| **1.1** | Secrets en clair détectés (Git, env, configs) | Résultat | 0 | 0 | 0 | 🟢 = 0 strict ⚠️ | GitGuardian / TruffleHog |
| **1.2** | MTTR incidents critiques | Activité | < 24h | < 8h | < 4h | universel | Wazuh / SIEM |

### ⚙️ Axe 2 — Industrialisation CI/CD

| ID | KPI | Type | J+30 | J+90 | J+365 | Seuils | Source |
|---|---|---|---|---|---|---|---|
| **2.1** | % pipelines avec scan SAST/secret bloquant | Résultat | 60% | 95% | 100% | universel | GitHub Actions + SonarQube |
| **2.2** | Fréquence de release en production | Activité | 1/sem | 2/sem | Continu | progressif | GitHub Actions |

### 📋 Axe 3 — Conformité réglementaire

| ID | KPI | Type | J+30 | J+90 | J+365 | Seuils | Source |
|---|---|---|---|---|---|---|---|
| **3.1** | % contrôles ISO 27001 conformes | Résultat | 60% | 85% | 100% | universel | Vanta / Drata |
| **3.2** | Non-conformités majeures résiduelles | Activité | < 10 | < 3 | 0 | 🟢 = 0 strict en J+365 ⚠️ | Audit interne / Vanta |

### 🏛️ Axe 4 — Gouvernance & valeur SI

| ID | KPI | Type | J+30 | J+90 | J+365 | Seuils | Source |
|---|---|---|---|---|---|---|---|
| **4.1** | Uptime plateforme Doctolib (SLA) | Résultat | 99,5% | 99,9% | 99,95% | dérogation : tous niveaux 🟢 si ≥ cible | Datadog / Grafana |
| **4.2** | % roadmap remédiation complétée | Activité | 30% | 80% | 100% | universel | Jira / PPM |

### 👥 Axe 5 — Compétences & culture sécurité

| ID | KPI | Type | J+30 | J+90 | J+365 | Seuils | Source |
|---|---|---|---|---|---|---|---|
| **5.1** | Taux de clic phishing simulé | Résultat | < 30% | < 15% | < 5% | inversé : 🟢 ≤ cible | KnowBe4 / Riot |
| **5.2** | % équipe IT formée cybersécurité | Activité | 50% | 90% | 100% | universel | LMS interne |

---

## 🟪 Niveau 2 — KPI Tactiques (15 KPI, drill-down)

> Listés sans cibles chiffrées (DEC-033). Servent à approfondir chaque axe lors d'une revue détaillée DSI/RSSI.

### Axe 1 — Sécurité (3 KPI N2)
- **1.N2.1** Nombre de vulnérabilités critiques ouvertes (CVSS ≥ 9)
- **1.N2.2** Délai moyen de rotation des secrets (jours)
- **1.N2.3** Couverture du secret scanning sur le code (% repos scannés)

### Axe 2 — CI/CD (3 KPI N2)
- **2.N2.1** Taux de succès des builds (%)
- **2.N2.2** Lead time moyen de déploiement (commit → prod)
- **2.N2.3** % couverture de tests automatisés

### Axe 3 — Conformité (3 KPI N2)
- **3.N2.1** Taux de complétion du registre RGPD
- **3.N2.2** Conformité HDS — % contrôles HDS validés
- **3.N2.3** Délai moyen de notification CNIL en cas d'incident

### Axe 4 — Gouvernance (3 KPI N2)
- **4.N2.1** Nombre d'incidents en production / mois
- **4.N2.2** Coût moyen par release (OPEX)
- **4.N2.3** Taux de présence au comité de pilotage mensuel

### Axe 5 — Compétences (3 KPI N2)
- **5.N2.1** Nombre de formations cybersécurité réalisées / mois
- **5.N2.2** Nombre de certifications individuelles obtenues (ISO 27001 LI, OSCP, CISSP…)
- **5.N2.3** Taux de signalement phishing par les employés (engagement positif)

---

## 🎨 Format visuel des slides du dashboard

- **Cartes KPI** : grosse valeur + tendance ↑↓ + sparkline 30 jours
- **Jauges** semi-circulaires pour les % (uptime, conformité, couverture)
- **Courbes tendance** pour suivi temporel
- **Code couleur** 🟢 🟠 🔴 selon DEC-031
- **Badge source** discret sous chaque KPI
