# Notes orales par slide — à copier dans Canva (Speaker Notes)

> **Usage** : pour chaque slide, copier le bloc "Notes" dans le champ Speaker Notes de Canva (icône 💬 en bas de l'éditeur).
> **Cible durée** : ~50-60 sec par slide en moyenne (4-5 slides × ~5 min par personne).
> **Ton** : posé, factuel, pas de lecture des bullets — on les illustre.

---

## S1 — Cover (P1, 30 sec)

> Bonjour. Nous sommes le cabinet [Nom]. Aujourd'hui, devant vous le COMEX de Doctolib, nous présentons notre stratégie de pilotage SI suite à la crise ISO 27001 que vous traversez. Notre équipe de 4 consultants — Clément, moi-même Benoît, Thibaut et Catarina — va vous exposer en 20 minutes notre approche : sortir de la crise, reconquérir la certification, et installer une gouvernance durable.

---

## S2 — Trois objectifs (P1, 50 sec)

> Une crise comme celle de Doctolib appelle trois réponses simultanées, qui structurent toute notre proposition.
> **Sortir de la crise** d'abord — sécuriser l'existant, contenir la fuite, restaurer la confiance immédiate.
> **Reconquérir la certification ISO 27001** ensuite — c'est un cycle de 12 mois, on vous explique comment.
> **Pérenniser la gouvernance** enfin — pour qu'une prochaine crise ne soit pas seulement subie, mais anticipée. Le tableau de bord stratégique que nous présenterons en fin d'exposé est l'épine dorsale de ce dispositif.

---

## S3 — Doctolib & enjeux santé (P1, 60 sec)

> Rappelons l'écosystème dans lequel s'inscrit cette crise.
> Doctolib, c'est plus de 80 millions de patients en Europe et 300 000 professionnels de santé. Ces volumes en font un acteur **systémique** de la santé numérique.
> Vous manipulez des données de catégorie ultra-sensible : RGPD article 9, hébergement HDS obligatoire, données de santé. Une fuite, ce n'est pas un incident technique — c'est un risque vital pour des patients et un risque réputationnel majeur.
> La disponibilité est elle aussi un enjeu vital : un médecin qui ne peut pas accéder à son agenda, un patient qui ne peut pas prendre rendez-vous, c'est un retard de soin.

---

## S4 — DSI Doctolib avant la crise (P1, 60 sec)

> Avant l'incident, votre DSI était mature **en apparence**. Mais nos premières analyses révèlent une fragilité structurelle.
> Des déploiements SSH manuels sur des VM, sans pipeline industriel. Des scripts non versionnés dispersés dans des dépôts personnels. **Pas de scan de sécurité bloquant** dans la chaîne CI/CD. Pas de rotation systématique des secrets de production.
> Et surtout — c'est ce qu'on entend souvent en mission — une **confiance excessive dans la maturité interne**. C'est précisément cette confiance qui a empêché de voir le risque venir.

---

## S5 — Le déclencheur — 8h00 un mail change tout (P2, 60 sec)

> 8h du matin. Votre RSSI ouvre sa boîte. Mail de l'auditeur ISO 27001 qui menait le pentest annuel. Phrase glaçante : **« Un de vos tokens de production circule sur le dark web. »**
> Le pentest était passé d'une approche boîte noire à une approche boîte grise — l'auditeur avait des informations limitées, mais a réussi à corréler avec des données de threat intelligence.
> En quelques heures, la chaîne de conséquences se déclenche : audit interne d'urgence, équipe de crise, premier décompte des dégâts.

---

## S6 — Diagnostic CQQCOQP (P2, 70 sec)

> Notre première étape : objectiver le diagnostic avec une méthode structurée. Nous utilisons le **CQQCOQP** — méthode classique du référentiel pédagogique du cours Pilotage SI.
> **Quoi** : un token API admin, en clair, dans un fichier de config commité. **Qui** : développeur senior sous pression, deadline produit. **Où** : dépôt GitHub d'un service back-end. **Quand** : commit de mai 2024, exposé pendant 11 mois. **Comment** : indexé par scrapers IA, revendu sur dark web. **Combien** : un token avec droits administrateur, accès complet aux bases médicales. **Pourquoi** : absence de hook secret-scanning bloquant, pas de rotation, culture de vélocité non équilibrée par culture sécurité.
> Voilà la photographie froide. Sans cette objectivation, toute remédiation serait du bricolage.

---

## S7 — Cartographie risques ISO 27005 (P2, 60 sec)

> Nous projetons ce risque sur la grille standard **ISO/IEC 27005**, celle du cours.
> Probabilité : moyenne — un secret commité en clair n'est pas la norme, mais reste fréquent dans l'industrie. Gravité : **très élevée** — données patient, certification, juridique, réputation.
> Position finale : **6 sur 8**. Au-dessus du seuil de tolérance ISO 27001. Conséquence directe : refus de renouvellement de certification.
> Ce diagnostic n'est pas pour accuser — c'est pour calibrer la réponse. Une remédiation cosmétique ne suffira pas.

---

## S8 — Conséquences en cascade (P2, 60 sec)

> Du point de départ technique, l'effet domino est immédiat.
> **Perte de la certification ISO 27001** : refus de renouvellement, perte de l'argument commercial principal sur les appels d'offres B2B.
> **Notification CNIL obligatoire** sous 72 heures, RGPD article 33 et 34. Données patients exposées = communication aux personnes concernées.
> **Fragilisation HDS** : la perte d'ISO 27001 est un signal négatif pour le maintien du label HDS.
> **Risque de churn** clients : cliniques, groupes hospitaliers, mutuelles peuvent réévaluer leurs contrats.
> **Risque réputationnel** dans la presse spécialisée santé.
> Quatre dimensions, une seule réponse : un pilotage SI structuré.

---

## S9 — Notre démarche : PDCA + 6 étapes (P3, 60 sec)

> Avant de plonger dans nos cinq axes, voici la méthode qui les structure.
> **PDCA** — la roue de Deming, fondement de l'ISO 27001 dans sa version 2022. Plan, Do, Check, Act. Chaque action de notre stratégie suit ce cycle.
> En complément, la **méthode des six étapes** du cours Tancovich — celle qui structure la conception d'un tableau de bord pilotage. Définir les objectifs, identifier les indicateurs, définir les seuils, choisir les visuels, déployer, itérer.
> Ces deux méthodes ne s'opposent pas. Elles se complètent : PDCA pilote la stratégie globale, les six étapes structurent l'outil de pilotage.

---

## S10 — 5 axes + 3 vagues (P3, 70 sec)

> Notre stratégie s'organise autour de **cinq axes** et **trois vagues temporelles**. C'est la photo d'ensemble — chaque axe fera l'objet d'une slide dédiée.
> Cinq axes : **Sécurité** et gestion des risques, **Industrialisation CI/CD**, **Conformité** réglementaire, **Gouvernance et valeur SI**, **Compétences et culture sécurité**. Pas un axe de moins, pas un axe de trop.
> Trois vagues temporelles : **Urgence J+30** — sécuriser et contenir. **Court terme J+90** — industrialiser et prouver. **Long terme J+365** — pérenniser et certifier. Ces horizons s'alignent avec le cycle ISO 27001 et avec la roadmap Doctolib.

---

## S11 — Axe Sécurité + écosystème outils (P3, 70 sec)

> Premier axe : la sécurité. Livrable phare de la vague urgence : un **Playbook fuite de secrets** opérationnel J+15, plus le déploiement d'un **Vault** centralisé.
> Côté outils — et nous insistons : ce sont des exemples du marché, pas une prescription. Pour le secret scanning : **GitGuardian** côté plateforme managée, **TruffleHog** en hook git développeur. Pour le vault : HashiCorp Vault ou AWS Secrets Manager. Pour le SIEM : **Wazuh** — qui a été cité par M. Tancovich pendant son cours — ou Splunk pour les volumes plus élevés.
> Vous voyez ici quelques captures GitGuardian sur la slide. Mais pour vous montrer ce que ça donne en pratique, on va vous faire tourner un secret scanner en direct.

---

## S12 — Démo live secret scanning (P3, 75 sec)

> *(P3 bascule en plein écran terminal)*
> Voici un repo Git de démonstration — repo type d'une équipe Doctolib avant remédiation. Quatre commits en arrière, un développeur a commité un fichier de configuration AWS contenant un token administrateur en clair. Personne n'a vu passer.
> Je lance TruffleHog. *(commande exécutée)*
> *(attendre 3-5 sec)*
> Et voilà. **Détection en quelques secondes**. L'outil identifie le commit, l'auteur, le fichier, la ligne, et le type de secret. Directement actionnable.
> Voilà ce qui aurait permis à Doctolib de détecter la fuite **avant** que le pentest ISO 27001 ne la révèle. On industrialise ça avec la CI/CD — slide suivante.

---

## S13 — Axe CI/CD + outils (P3, 60 sec)

> Deuxième axe : industrialiser la chaîne CI/CD pour que l'incident d'hier devienne impossible demain.
> Livrable phare : des pipelines GitHub Actions avec **quality gate bloquant** — secret scan, SAST, DAST. Pas de merge si le gate ne passe pas. Plus de débat.
> Outils marché : GitHub Actions ou GitLab CI pour l'orchestration. SonarQube ou Snyk pour le SAST. OWASP ZAP pour le DAST.
> Référentiels : les **DORA metrics** côté DevOps — fréquence de déploiement, lead time, MTTR. **OWASP Top 10** côté sécurité applicative.

---

## S14 — Axe Conformité + outils (P3, 60 sec)

> Troisième axe : la conformité. Livrable phare : un Plan ISO 27001 complet, un dossier HDS à jour, et un registre RGPD opérationnel.
> Outils GRC du marché : **Vanta** ou **Drata** — automatisation des contrôles, génération des preuves d'audit, suivi continu de la conformité. Pour Doctolib qui doit recertifier ISO 27001, Drata serait probablement préféré, mais c'est une recommandation à challenger.
> Documentation : Confluence couplé aux templates ANSSI.
> Cette slide ferme le bloc des trois axes techniques. Les deux suivants, gouvernance et compétences, sont l'enveloppe humaine.

---

## S15 — Axes Gouvernance & Compétences (P3, 60 sec)

> Quatrième axe : la gouvernance. Le tableau de bord stratégique qu'on va vous présenter dans deux slides est son outil central. Trois comités vont l'animer : opérationnel hebdo, tactique mensuel, stratégique trimestriel COMEX.
> Cinquième axe : les compétences. Trois niveaux de programme. **Sensibilisation pour TOUS** — e-learning trimestriel, tous métiers confondus. **Formation cyber DevSecOps** pour les équipes IT. **Certifications individuelles** pour le RSSI et les leads — ISO 27001 Lead Implementer, OSCP, CISSP. Et un **phishing simulé trimestriel**, pour mesurer concrètement la culture sécurité.
> Référentiel : ITIL pour la gouvernance des services, ANSSI pour la sensibilisation.

---

## S16 — Tableau de bord COMEX Niveau 1 (P4, 90 sec) ⭐ SLIDE CŒUR DU SUJET

> Voici l'outil central de notre dispositif : **le tableau de bord stratégique Niveau 1**, vue COMEX.
> Dix indicateurs, deux par axe — un de résultat, un d'activité. Chaque indicateur est calé sur trois horizons : J+30, J+90, J+365. Et chaque indicateur a une source clairement identifiée.
> Quelques exemples : **KPI 1.1 — Secrets en clair détectés** : objectif zéro strict, dès J+30. **KPI 2.1 — Pourcentage de pipelines avec scan bloquant** : 60% J+30, 95% J+90, 100% J+365. **KPI 3.1 — Pourcentage de contrôles ISO 27001 conformes** : 60, 85, 100. **KPI 5.1 — Taux de clic phishing simulé** : 30%, 15%, 5%.
> Codes couleur vert/orange/rouge sur seuils universels — sauf dérogations sur KPI critiques. Lecture instantanée pour le COMEX. Drill-down disponible pour la DSI — slide suivante.

---

## S17 — Drill-down Niveau 2 (P4, 60 sec)

> Au-dessous du Niveau 1 stratégique, **15 indicateurs Niveau 2 tactiques** — 3 par axe — pour la DSI et le RSSI.
> Exemple sur l'axe Sécurité : **vulnérabilités CVSS supérieures à 9 ouvertes**, **délai moyen de rotation des secrets en jours**, **couverture du secret scanning sur le code**.
> Même structure sur les quatre autres axes. C'est la cuisine technique qui alimente le tableau de bord stratégique.

---

## S18 — Gouvernance 3 niveaux (P4, 60 sec)

> Pour faire vivre ces indicateurs : une gouvernance en pyramide, calquée sur le référentiel ITIL.
> Niveau **stratégique** : COMEX trimestriel, vision Niveau 1, décisions d'arbitrage et de budget.
> Niveau **tactique** : DSI plus RSSI plus DAF, mensuel, vision Niveau 1 et Niveau 2, ajustements tactiques.
> Niveau **opérationnel** : RSSI plus équipes, hebdomadaire, vision Niveau 2, exécution.
> En phase de crise — vague urgence — le COMEX passe à mensuel. Retour à trimestriel après recertification.

---

## S19 — Coûts, ROI, coût de la non-conformité (P4, 75 sec)

> Parlons argent. Notre estimation cabinet pour Doctolib : **500 000 à 1 200 000 euros par an**, toutes vagues confondues. Réparti par axe en fourchettes — détail dans le rapport.
> Ratio CAPEX vs OPEX : 80% OPEX, 20% CAPEX. Cohérent avec une stratégie cloud-first et SaaS-first.
> Mais ce qu'il faut surtout mesurer, c'est le **coût de la non-conformité**.
> Amende RGPD : jusqu'à **4% du chiffre d'affaires mondial** ou 20 millions d'euros — article 83. Pour Doctolib, on estime un risque réel de 2 à 5 millions en cas de notification CNIL avec données patient.
> Coût moyen d'une fuite de données : **4 millions d'euros**, rapport IBM Cost of a Data Breach.
> L'investissement annuel proposé est très inférieur à un seul incident moyen.

---

## S20 — Conclusion : 10 principes (P4, 90 sec) ⭐ FLATTERIE ÉLÉGANTE

> Pour conclure, nous nous engageons à porter ce dispositif autour de dix principes directeurs. Vous reconnaîtrez peut-être les **dix commandements du cours Pilotage SI** que nous adaptons ici à Doctolib :
> 1. Du temps pour la sécurité, on dégagera.
> 2. Sur une démarche structurée, on s'appuiera.
> 3. La sécurité by design, on concevra.
> 4. Le métier, on n'alourdira pas.
> 5. Ni paranoïa ni angélisme.
> 6. Le mode de pensée de l'attaquant, on adoptera.
> 7. La confiance n'exclut pas le contrôle.
> 8. Humbles mais déterminés.
> 9. De ses erreurs et de celles des autres, on apprendra.
> 10. L'inévitable, on refusera ; l'inattendu, on envisagera.
>
> *(marquer une pause, regarder le jury)*
>
> Et notre devise — empruntée à votre cours — **EFFICACITÉ. SIMPLICITÉ. PERFORMANCE.**

---

## S21 — Merci & Q&A (P4, 30 sec)

> Merci de votre attention. Nous sommes prêts pour vos questions.
> Méthodologie inspirée du cours Pilotage de la stratégie SI dispensé par Ivan Tancovich — Tanco & Co, Skyprotect.com, Chepakee.

---

## 💡 Conseils oral (rappel pour toute l'équipe)

- **Ne pas lire les slides** — illustrer, pas réciter.
- **Regard public** : balayer la salle, pas l'écran.
- **Position latérale** : ne jamais cacher l'écran.
- **Transitions entre actes** : nommer la personne suivante (« Je passe la parole à Catarina pour le diagnostic »).
- **Respiration** : alternance parole / silence courts. Pas de pavé continu.
- **Démo S12** : la commande TruffleHog est dans `demo/SETUP.md`. Répéter trois fois ce soir.
