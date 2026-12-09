#!/bin/sh

IPK_URL="https://github.com/omarovic2044/omar/blob/main/ipk/enigma2-plugin-softcams-ncam_V15.9-r0_all.ipk"
TMP_IPK="/tmp/enigma2-plugin-softcams-ncam_V15.9-r0_all"

echo "=== Telechargement du plugin Enigma2 ==="
if command -v wget >/dev/null 2>&1; then
    wget -q -O "$TMP_IPK" "$https://github.com/omarovic2044/omar/blob/main/ipk/enigma2-plugin-softcams-ncam_V15.9-r0_all.ipk"
elif command -v curl >/dev/null 2>&1; then
    curl -sSL -o "$TMP_IPK" "$https://github.com/omarovic2044/omar/blob/main/ipk/enigma2-plugin-softcams-ncam_V15.9-r0_all.ipk"
else
    echo "Erreur : ni wget ni curl n'est disponible sur ce recepteur."
    exit 1
fi

if [ ! -s "$TMP_IPK" ]; then
    echo "Erreur : le telechargement a echoue ou le fichier est vide."
    exit 1
fi

echo "=== Mise a jour des paquets et installation ==="
opkg update
opkg install --force-overwrite "$TMP_IPK"
STATUS=$?

rm -f "$TMP_IPK"

if [ "$STATUS" -eq 0 ]; then
    echo "=== Installation reussie ! ==="
    echo "Redemarrage d'Enigma2 dans 3 secondes..."
    sleep 3
    init 4 && sleep 2 && init 3
else
    echo "=== Echec de l'installation (code $STATUS) ==="
    exit "$STATUS"
fi