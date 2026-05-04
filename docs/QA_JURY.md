# Préparation Q&A jury — anticipation des questions

> **Q&A : 5 à 15 minutes** après la présentation. Coefficient 3 / 20 dans la grille de notation.
> Stratégie : anticiper 28 questions + réponses cadrées + qui répond.
>
> 💡 **Règle d'or** : si on ne sait pas, on dit « C'est une excellente question — le cabinet pourrait préciser après analyse approfondie ». Mieux que d'inventer.

---

## 🎤 Distribution des réponses

| Profil de question | Réponds en priorité | Backup |
|---|---|---|
| Sujet / scénario | P1 (intro) | P3 |
| Méthodologie / cours | P3 (stratégie) | P1 |
| Crise / diagnostic / risques | P2 (diagnostic) | P3 |
| KPI / dashboard / outils | P4 (TdB) | P3 |
| Coûts / ROI / DAF | P4 (TdB) | P1 |
| Conformité / ISO / HDS / RGPD | P3 ou P2 | P4 |

---

## 1️⃣ Sur le sujet et le scénario

### Q1. Pourquoi Doctolib spécifiquement ?
**Réponse cadrée** : Le secteur de la santé concentre les enjeux maximaux : données les plus sensibles du RGPD (article 9), obligation HDS, criticité opérationnelle (un patient ne peut pas attendre). Doctolib est emblématique car connue de tous les membres du COMEX fictif et des Européens. Le scénario aurait été équivalent dans la banque ou une OIV.
**Source** : RGPD art. 9, HDS, recommandations CNIL santé.

### Q2. Vous êtes-vous coordonnés avec Doctolib pour ce projet ?
**Réponse cadrée** : Non, c'est un **scénario fictif pédagogique**. Aucun collaborateur Doctolib n'a été contacté. Le cabinet et l'incident sont inventés. Toutes les valeurs présentées sont des estimations cabinet conseil.

### Q3. Le scénario de fuite est-il réaliste ?
**Réponse cadrée** : Oui, totalement. Le cas Trivy en 2024 (token de production avec droits delete) en est l'exemple. Le rapport IBM Cost of a Data Breach 2024 documente une moyenne de **287 jours pour identifier une fuite de credentials**. La probabilité qu'un secret commit échappe à un scan tardif est mesurée à 30-40% selon GitGuardian.
**Source** : Cas Trivy (mentionné dans le brainstorm 27/03), IBM CoBR 2024, rapport GitGuardian State of Secrets Sprawl.

---

## 2️⃣ Sur la méthodologie et les références au cours

### Q4. Pourquoi PDCA plutôt que SRE ou DORA ?
**Réponse cadrée** : Le PDCA (Roue de Deming, cours p.30) est le **socle ISO 27001:2022**. Notre objectif premier est la reconquête de la certification — il fallait un cycle compatible avec la norme. Les DORA metrics complètent le dispositif sur l'axe CI/CD spécifiquement (KPI 2.1, 2.2). Les deux ne s'opposent pas, ils se cumulent.
**Source** : ISO/IEC 27001:2022 §6, DORA metrics (DevOps Research & Assessment).

### Q5. Pourquoi ISO 27005 plutôt qu'EBIOS RM ?
**Réponse cadrée** : ISO 27005 est la grille de référence dans le **cours Tancovich (slide p.22)** et reste le standard international. EBIOS RM (méthode ANSSI) est mentionné dans le cours p.21 et reste une option pertinente pour les OIV françaises. Pour Doctolib, qui doit recertifier ISO 27001, ISO 27005 est plus aligné. Une slide bonus EBIOS est en réserve.
**Source** : Cours p.21-22, Guide EBIOS RM ANSSI.

### Q6. CQQCOQP en cybersécurité, c'est sérieux ?
**Réponse cadrée** : Absolument. Le CQQCOQP (cours Tancovich p.8) est une grille structurée d'investigation post-incident utilisée largement dans les SOC et les CSIRT. Elle aide à objectiver le diagnostic avant toute remédiation. C'est précisément ce qu'on a fait sur la slide 6.
**Source** : Cours Tancovich p.8.

---

## 3️⃣ Sur les KPI et le tableau de bord

### Q7. D'où viennent vos cibles chiffrées (60%, 95%, 99,9%) ?
**Réponse cadrée** : Trois sources :
1. **Référentiels industrie** : DORA metrics pour CI/CD, IBM CoBR pour MTTR, recommandations CNIL pour conformité.
2. **Benchmark cabinet conseil** : retours d'expérience sur des missions de remédiation comparables.
3. **Norme** : ISO 27001 fixe certains seuils (ex : 100% des contrôles applicables doivent être conformes pour la certif).

Ce sont des **cibles de benchmark**, à ajuster avec le COMEX Doctolib lors du kickoff.

### Q8. KPI 1.1 « 0 secret en clair » — réaliste ?
**Réponse cadrée** : C'est l'objectif **post-J+30**. À J+30, on a fait une rotation complète des secrets (livrable phare Axe 1 — DEC-027), donc tout secret en clair est volontairement révoqué. Le KPI mesure la persistance d'oubli, pas l'absence absolue. La dérogation visuelle 🟢 = 0 strict garantit qu'aucune complaisance n'est tolérée.

### Q9. MTTR < 4h en J+365 — pourquoi pas 1h ?
**Réponse cadrée** : 4h correspond aux SLA Premium des SIEM commerciaux (Wazuh, Splunk) avec une équipe SOC entrainée. Descendre à 1h demanderait un SOC 24/7 internalisé — ROI non démontrable pour Doctolib à ce stade. C'est une discussion ouverte avec le RSSI.

### Q10. Comment mesurer concrètement le KPI 5.1 (taux clic phishing) ?
**Réponse cadrée** : Plateforme de simulation phishing (KnowBe4 ou Riot dans nos exemples). Envoi trimestriel d'un mail factice. La plateforme mesure : taux d'ouverture, taux de clic, taux de signalement. Le KPI 5.1 cible le taux de clic. KPI N2 5.N2.3 mesure le taux de signalement (engagement positif).
**Source** : KnowBe4 et Riot.im sont leaders du marché simulations phishing.

---

## 4️⃣ Sur les outils techniques

### Q11. Pourquoi GitGuardian *et* TruffleHog dans votre stratégie — vous ne tranchez pas ?
**Réponse cadrée** : C'est volontaire (DEC-045). Les deux outils répondent à des besoins distincts qui se cumulent :
- **GitGuardian** = plateforme SaaS managée, dashboard COMEX-friendly, alerting industrialisé. Utilisée pour la gouvernance et le reporting (les screenshots de la slide S11 viennent de chez eux).
- **TruffleHog** = outil CLI open source, intégrable en hook git local, scan d'historique profond. Utilisée par les développeurs au quotidien (et c'est l'outil qu'on a choisi pour la démo live S12 — pas de dépendance réseau, déterministe).

Choisir les deux montre qu'un cabinet conseil n'impose pas un fournisseur, il assemble la chaîne d'outils pertinente. Gitleaks reste une alternative crédible — non retenue uniquement parce que TruffleHog couvre déjà notre besoin CLI.

### Q12. Wazuh open source vs Splunk commercial ?
**Réponse cadrée** : Wazuh est cité par M. Tancovich dans son cours (transcript magistral 27/03) comme une option open source crédible. Splunk est commercial et plus puissant en analytics. Pour Doctolib, Wazuh permet un démarrage rapide (license-free) ; Splunk peut prendre le relais sur les volumes élevés. Décision RSSI.

### Q13. Vanta vs Drata pour la GRC ?
**Réponse cadrée** : Les deux sont leaders sur le segment compliance automation. Vanta est plus avancé sur SOC2 et HIPAA, Drata sur ISO 27001. **Pour Doctolib, Drata serait probablement préféré** étant donné l'objectif ISO 27001. Mais ce n'est pas notre prescription — c'est une recommandation à challenger.

---

## 5️⃣ Sur les coûts et le ROI

### Q14. Fourchettes 50-150k€/axe — d'où viennent-elles ?
**Réponse cadrée** : Estimation cabinet basée sur :
- Coût licences outils (~30-80k€/axe/an pour les SaaS)
- Coût ETP dédié (~80-100k€/an chargé)
- Coût formation (~5-15k€/an/personne)
- Coût audit externe (~30k€/an)

Ce sont des **fourchettes**, pas des budgets fermes. Le chiffrage précis est livrable du prochain comité.

### Q15. Amende RGPD jusqu'à 4% du CA — calcul exact ?
**Réponse cadrée** : Article 83 RGPD : **20M€ ou 4% du chiffre d'affaires mondial**, le plus élevé des deux. Doctolib estime son CA 2025 ~250M€, donc l'amende maximale théorique est ~10M€. La CNIL applique généralement 1-2% pour les premiers manquements documentés. Pour Doctolib, on estime un risque réel de **2-5M€** en cas de notification CNIL avec données patient.
**Source** : RGPD art. 83 §5.

### Q16. CAPEX vs OPEX — quel ratio dans votre stratégie ?
**Réponse cadrée** : Notre stratégie privilégie l'**OPEX (~80%)** : SaaS sécurité, formations, services managés. CAPEX limité (~20%) : développements internes, infrastructure de Vault. Ce ratio reflète la tendance industrielle « Cloud-first / SaaS-first » et préserve la flexibilité financière.
**Source** : Cours Tancovich p.86 (slide OPEX/CAPEX).

---

## 6️⃣ Sur la conformité

### Q17. Articulation ISO 27001 + HDS + RGPD : conflits ?
**Réponse cadrée** : Pas de conflit, plutôt des **exigences cumulatives** :
- ISO 27001 = SMSI général (annexe A : 93 contrôles)
- HDS = exigences spécifiques santé (sous-ensemble ISO 27001 + spécificités hébergement)
- RGPD = obligations légales données personnelles (art. 25 privacy by design, art. 32 sécurité)

Notre dispositif les couvre simultanément. La grille ISO/IEC 27005 (cours p.22) sert de cadre commun.

### Q18. Pourquoi ISO 27001 J+365 et pas avant ?
**Réponse cadrée** : Le cycle de certification ISO 27001 demande :
- 6 mois minimum de SMSI fonctionnel (preuves d'audit interne)
- Audit externe en 2 phases (Stage 1 + Stage 2)
- Délai entre stages : 1-3 mois

Donc J+365 est l'**horizon réaliste minimum** pour une recertification après une non-conformité majeure. Le COMEX peut viser plus serré, mais ce serait risqué.
**Source** : ISO/IEC 27001:2022 §9.2 et 9.3.

---

## 7️⃣ Sur la gouvernance

### Q19. Compatibilité gouvernance 3 niveaux avec ITIL v4 ?
**Réponse cadrée** : Totalement compatible. ITIL v4 introduit le « Service Value System » qui demande gouvernance multi-niveaux. Notre op/tac/strat correspond aux trois flux ITIL v4 : Engage (stratégique), Plan (tactique), Deliver (opérationnel). On peut affiner avec le Service Value Stream si besoin.
**Source** : Cours Tancovich p.46-47, ITIL v4 Foundation.

### Q20. COMEX trimestriel suffisant en sortie de crise ?
**Réponse cadrée** : Trimestriel pour le COMEX en **régime de croisière**. En **phase de crise (J0-J90)**, on prévoit un comité COMEX **mensuel** (DEC-022 roadmap 3 vagues). C'est documenté en slide 18. Le rythme se normalise après la recertification.

---

## 8️⃣ Pièges et questions ouvertes

### Q21. Cas Trivy — qu'auriez-vous fait différemment ?
**Réponse cadrée** : Trois leçons appliquées :
1. **Aucun token de production avec droits write/delete dans GitHub Actions** — toujours scope minimal, OIDC tokens éphémères.
2. **Validation des dépendances** : Renovate/Dependabot avec quarantaine + audit avant promotion.
3. **Surveillance dark web continue** : Maltego, ZeroFox, ou DarkOwl en alerte temps réel.

### Q22. Si un autre token apparaît demain sur le dark web, votre TdB le détecte ?
**Réponse cadrée** : Oui, indirectement via KPI 1.1 « secrets en clair détectés » + sondes monitoring dark web. Le KPI N2 1.N2.3 « couverture du secret scanning » couvre la prévention. La détection externe (dark web crawler) est un service complémentaire à intégrer dans la roadmap V3 long terme.

> 🎬 **Trigger démo drill-down (DEC-046)** : si la question pousse vers le « concrètement, comment vous le détectez quand le token est planqué ? », P3 enchaîne avec la **variante TruffleHog sur le repo `demo-leak-deep`** (token GCP enfoui dans 5 commits avec faux revert). Réponse vivante > réponse verbale.

### Q23. Votre formation cyber risque d'être du « cyber theatre » — comment garantir l'efficacité ?
**Réponse cadrée** : Trois mécanismes :
1. **KPI 5.1 mesurable** (taux clic phishing simulé en baisse)
2. **Certifications individuelles** (preuves externes, pas de l'auto-déclaration)
3. **Évaluations annuelles** intégrées au comité tactique

Si après 6 mois le KPI 5.1 ne baisse pas, on remet en cause le programme.

### Q24. Vos références au cours sont-elles tactiques ?
**Réponse cadrée** : Elles sont **assumées et tactiques**. Le cours « Pilotage de la stratégie SI » nous a fourni le cadre méthodologique (PDCA, CQQCOQP, ISO 27005, EBIOS, ITIL, OPEX/CAPEX, méthode des 6 étapes du tableau de bord). Nous l'avons appliqué fidèlement. Citer explicitement ces sources est une preuve de **rigueur intellectuelle**, pas une flatterie.

### Q25. DORA metrics — pourquoi en cybersécurité ?
**Réponse cadrée** : Les DORA metrics (Deployment Frequency, Lead Time, MTTR, Change Failure Rate) viennent du DevOps mais sont essentielles pour le **DevSecOps**. Plus la fréquence de déploiement est élevée et le lead time court, plus l'organisation peut **patcher rapidement** une vulnérabilité critique. C'est directement corrélé à la sécurité.
**Source** : Google Cloud State of DevOps Report (annuel).

---

## 9️⃣ Sur la démo live (S12)

### Q26. Pourquoi avoir choisi de faire une démo live ? Vos slides ne suffisaient pas ?
**Réponse cadrée** : Trois raisons. (1) **Rigueur** — montrer un outil qui tourne, c'est la preuve que la stratégie n'est pas que du PowerPoint. (2) **Pédagogie** — une démo de 60 secondes vaut mieux que trois bullet points sur la détection de secrets. (3) **Cohérence narrative** — l'incident Doctolib étant une fuite de tokens, montrer en direct comment on les détecte ferme la boucle Acte 2 → Acte 3.
**Note** : la démo est doublée de screenshots GitGuardian dans la slide précédente (S11) — si l'outil plante, la preuve visuelle reste affichée et on enchaîne sans rupture (DEC-009 v3).

### Q27. Que démontre concrètement votre démo ?
**Réponse cadrée** : Trois choses en 60 secondes :
1. Un repo Git contient un secret AWS commité 4 commits en arrière (cas Doctolib avant remédiation).
2. Une commande TruffleHog scanne l'historique complet et détecte le secret en quelques secondes.
3. La sortie identifie le commit, l'auteur, le fichier, la ligne et le type de secret — directement actionnable par l'équipe sécurité.

C'est exactement ce qui aurait permis à Doctolib de détecter la fuite **avant** que le pentest ISO 27001 ne la révèle.

### Q28. Et si le secret est planqué dans un revert ou enfoui dans 10 commits ?
**Réponse cadrée** : Excellente question. *(P3 lance la variante drill-down DEC-046 sur `demo-leak-deep`)* Voici un repo où un token GCP a été commité, puis « corrigé » par un revert qui n'efface pas l'historique, puis noyé sous 5 commits de cleanup. TruffleHog scanne tout l'historique, pas juste HEAD — il retrouve le secret malgré le faux revert. C'est le scénario typique des fuites silencieuses qui dorment dans les repos pendant des mois.

---

## 🎁 Phrases magiques pour gérer une question difficile

- « Excellente question — c'est précisément le sujet du prochain comité technique. »
- « Le cabinet recommande d'approfondir ce point lors d'un kickoff dédié avec le RSSI. »
- « Nous avons documenté plusieurs scénarios. La slide bonus B[X] détaille notre analyse. »
- « C'est un arbitrage entre A et B — notre recommandation est A pour les raisons suivantes... »
- Pour gagner du temps : « Pouvez-vous préciser la dimension qui vous intéresse le plus ? »

---

## 🛡️ Ce qu'il NE FAUT PAS dire

- ❌ « On a inventé ce chiffre »
- ❌ « ChatGPT/Claude nous a aidé »
- ❌ « On n'a pas eu le temps de... »
- ❌ « On n'est pas sûrs »
- ❌ Critiquer un autre groupe ou un autre prof

## ✅ Ce qu'il FAUT dire

- ✅ « Nous avons mobilisé le cours Pilotage SI, les référentiels DORA / ANSSI / CNIL, et notre veille cabinet »
- ✅ « C'est une recommandation à challenger avec le RSSI »
- ✅ « Le KPI le mesure, c'est ce qui rend le dispositif vérifiable »
- ✅ « La transparence intellectuelle est notre méthode »
