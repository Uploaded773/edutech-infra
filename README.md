# Projet Reseaux — EduTech

Configurations et scripts d'un laboratoire reseau Linux : application Flask/PostgreSQL,
Nginx, authentification LDAP/SSSD, Samba/CUPS, observabilite, sauvegardes et SSH.

## Contenu

| Dossier | Contenu |
| --- | --- |
| `application/app` | Application, conteneurs et configuration Nginx |
| `dns-dhcp` | Declaration des zones DNS presente dans l'archive source |
| `ldap-samba-cups` | Authentification, partages et impression |
| `observabilite/obs` | Prometheus, Grafana, tableau de bord et webhook |
| `reseau` | Netplan et captures de configuration du laboratoire |
| `sauvegardes/scripts` | Scripts de sauvegarde, PKI et pare-feu |
| `ssh-securite` | Configuration SSH et etat du pare-feu |

Les adresses privees, le domaine `edutech.local` et le compte technique `edadmin`
sont conserves pour comprendre le laboratoire. Les fichiers sont un export de
configuration, pas un installateur complet. Certains fichiers references (zones DNS,
certificats, environnement Restic) doivent etre prepares separement. Les chemins
`/home/edadmin/edutech-kit/app` des sauvegardes correspondent a l'installation
d'origine et doivent etre adaptes si les fichiers sont installes ailleurs.

## Secrets a creer localement

Les deux fichiers de mots de passe d'origine ont ete retires. Les fichiers Compose
continuent de lire leurs secrets depuis les chemins suivants :

- `application/app/secrets/db_password`
- `observabilite/obs/secrets/grafana_password`

Sur une **nouvelle installation Linux**, depuis la racine de ce depot, cette commande
cree uniquement les fichiers absents. Elle n'affiche pas les valeurs et refuse
d'ecraser les fichiers existants :

```bash
python3 - <<'PY'
import os
import secrets
from pathlib import Path

os.umask(0o077)
for name in ('application/app/secrets/db_password',
             'observabilite/obs/secrets/grafana_password'):
    path = Path(name)
    path.parent.mkdir(parents=True, exist_ok=True, mode=0o700)
    try:
        with path.open('x', encoding='utf-8') as handle:
            handle.write(secrets.token_urlsafe(32) + '\n')
    except FileExistsError:
        print('Conserve : ' + str(path))
PY
```

Pour une installation existante, conserver les secrets correspondants aux services
ou effectuer une rotation dans les services eux-memes. Remplacer seulement un fichier
ne change pas automatiquement le mot de passe deja initialise dans PostgreSQL ou Grafana.
Verifier aussi les droits de lecture necessaires aux utilisateurs des conteneurs.
Ne jamais copier les valeurs dans ce README, un commit ou une capture d'ecran.

## Publication

Extraire le ZIP puis publier son contenu dans le depot, en incluant `.gitignore`.
L'archive publique ne contient aucun historique Git. Les protections de `.gitignore`
ne retirent pas des fichiers deja suivis et ne protegent pas un envoi manuel sur le Web.
Avant chaque publication, verifier les fichiers ajoutes. Si les anciens secrets ont
deja ete publies ou partages publiquement, les remplacer dans les services concernes
et nettoyer l'historique du depot existant.

Voir `documentation/REVISION_PUBLICATION.md` pour la portee de la revision.
