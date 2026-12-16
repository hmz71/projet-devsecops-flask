# Journal d'usage de l'IA

| Date et étape | Outil IA et objectif du prompt | Ce que j'ai retenu | Ce que j'ai vérifié, modifié ou rejeté |
|---|---|---|---|
| 15/12 fiche 1 | Claude : guider les commandes Terraform et kubectl | Le dépôt fourni contenait un terraform.tfstate du prof : à supprimer avant init | J'ai supprimé l'état, vérifié le plan (21 ressources) avant apply |
| 16/12 fiche 1 | Claude : « kubectl get nodes n'affiche aucun nœud après redémarrage du Lab » | Les instances du node group tournaient mais ne se réinscrivaient pas ; on peut les supprimer, le node group en recrée | J'ai vérifié l'état du node group (ACTIVE), terminé les 2 instances, obtenu 2 nœuds Ready |
| 16/12 fiche 2 | Claude : écrire l'endpoint /hello et 2 tests | Une variable d'URL `<nom>` est passée en paramètre à la fonction | Tests lancés : 4 passed, couverture 100 % |
| 16/12 fiche 2 | Claude : Dockerfile multi-stage distroless commenté | --target + PYTHONPATH, Python 3.11 des deux côtés, ENTRYPOINT en forme JSON car pas de shell | Build, run (version=local), utilisateur nonroot vérifié avec docker inspect, taille comparée |
| 16/12 fiche 2 | Claude : erreur « read-only file system » au build | Mon disque C: était plein, le disque de Docker est passé en lecture seule | Nettoyé le cache de build seulement (docker builder prune), pas mes conteneurs |
