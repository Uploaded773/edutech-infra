# Revision avant publication

Archive source : `asd.zip`. Les 38 fichiers de l'archive ont ete inventories.
Les 36 fichiers hors secrets ont ete lus comme texte ; les deux valeurs de secret
ont servi uniquement a verifier leur absence dans le contenu final.

## Modifications

- Suppression de `application/app/secrets/db_password` (PostgreSQL).
- Suppression de `observabilite/obs/secrets/grafana_password` (Grafana).
- Retrait des quatre noms alternatifs d'interfaces derives d'adresses MAC dans
  `reseau/reseau-gw01/interfaces.txt`. La capture est signalee comme anonymisee.
- Ajout d'un `.gitignore` pour les secrets, cles, fichiers d'environnement,
  sauvegardes et donnees locales.
- Ajout d'un `.dockerignore` pour exclure les secrets du contexte de construction.
- Ajout des instructions de creation locale des secrets et de publication.

## Verification et limites

Recherche de cles privees, jetons courants, mots de passe codes en dur, identifiants
dans les URL, empreintes de mots de passe et donnees personnelles visibles.
Les correspondances restantes relatives aux secrets sont des chemins de fichiers,
des noms de variables ou des directives de configuration. Les noms d'algorithmes
OpenSSH contenant `@openssh.com` ne sont pas des adresses personnelles.
Aucun autre secret ou renseignement personnel evident n'a ete identifie.

Les adresses privees, noms de machines, groupes et compte technique du laboratoire
restent visibles. L'archive ne contient pas de captures d'ecran, de documents binaires,
de base de donnees ou d'historique Git. Les commentaires et metadonnees de l'ancien
ZIP ne sont pas recopies. Les secrets retires sont absents des fichiers finaux,
y compris leurs representations usuelles en Base64 et hexadecimal.

La revision porte sur cette archive seulement : elle ne couvre pas un depot GitHub
existant ni son historique. Elle n'est pas un audit de securite des services et
ne garantit pas l'absence de tout secret arbitrairement encode. Aucun service
n'a ete demarre ni aucune configuration appliquee sur les machines du laboratoire.
