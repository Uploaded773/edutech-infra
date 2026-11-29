#!/usr/bin/env bash
set -Eeuo pipefail
umask 077
dest="$HOME/edutech-pki"
test ! -e "$dest" || { echo "Le dossier $dest existe deja; aucun remplacement"; exit 1; }
mkdir "$dest"
cd "$dest"
openssl genpkey -algorithm RSA -pkeyopt rsa_keygen_bits:3072 \
  -aes-256-cbc -out ca.key
openssl req -new -x509 -sha256 -days 1825 -key ca.key -out ca.crt \
  -subj '/CN=EduTech Lab CA' \
  -addext 'basicConstraints=critical,CA:TRUE' \
  -addext 'keyUsage=critical,keyCertSign,cRLSign'
for name in infra01 portal; do
 openssl req -new -newkey rsa:2048 -nodes -keyout "$name.key" \
  -out "$name.csr" -subj "/CN=$name.edutech.local"
 printf '%s\n' 'basicConstraints=critical,CA:FALSE' \
  'keyUsage=critical,digitalSignature,keyEncipherment' \
  'extendedKeyUsage=serverAuth' "subjectAltName=DNS:$name.edutech.local" > "$name.ext"
 openssl x509 -req -in "$name.csr" -CA ca.crt -CAkey ca.key \
  -CAcreateserial -out "$name.crt" -days 365 -sha256 -extfile "$name.ext"
done
echo "Fichiers crees dans $dest. Ne jamais publier les cles dans Git."
