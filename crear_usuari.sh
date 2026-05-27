#!/bin/bash

if [ $# -ne 2 ]; then
    echo "Us: $0 nom_usuari nom_grup"
    exit 1
fi

if [ "$EUID" -ne 0 ]; then
    echo "Error: cal executar com a root"
    exit 1
fi

USUARI=$1
GRUP=$2

useradd -m -g "$GRUP" "$USUARI" > /dev/null 2>&1

PASSWORD=$(tr -dc 'A-Za-z0-9' </dev/urandom | head -c 10)

echo "$USUARI:$PASSWORD" | chpasswd

chage -d 0 "$USUARI"

HOME_DIR=$(eval echo "~$USUARI")
echo "Usuari '$USUARI' creat correctament"
echo "Grup: $GRUP"
echo "Home: $HOME_DIR"
echo "Password: $PASSWORD"
echo "L'usuari haura de canviar el password en el proxim login."
