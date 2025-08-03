#!/bin/bash

# SOUPEDECODE CTF - Script de Test Rapide
# Usage: ./quick_test.sh <TARGET_IP>

TARGET=${1:-"<TARGET_IP>"}
DOMAIN="soupedecode.local"

# Couleurs
RED='\033[0;31m'
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
BLUE='\033[0;34m'
NC='\033[0m'

echo -e "${BLUE}SOUPEDECODE CTF - Tests Rapides${NC}"
echo "Cible: $TARGET"
echo "=================================="

# Test 1: Connectivité
echo -n "Test connectivité... "
if ping -c 1 $TARGET &>/dev/null; then
    echo -e "${GREEN}OK${NC}"
else
    echo -e "${RED}ÉCHEC${NC}"
    exit 1
fi

# Test 2: Ports critiques
echo "Test ports critiques:"
for port in 88 135 139 389 445 3389 5985; do
    echo -n "  Port $port... "
    if timeout 3 bash -c "</dev/tcp/$TARGET/$port" &>/dev/null; then
        echo -e "${GREEN}OUVERT${NC}"
    else
        echo -e "${RED}FERMÉ${NC}"
    fi
done

# Test 3: SMB Anonymous
echo -n "SMB anonymous... "
if smbclient -L //$TARGET -N &>/dev/null; then
    echo -e "${GREEN}AUTORISÉ${NC}"
else
    echo -e "${YELLOW}BLOQUÉ${NC}"
fi

# Test 4: Credentials rapides
echo "Test credentials rapides:"
QUICK_CREDS=("admin:admin" "administrator:administrator" "guest:guest" "ybob317:ybob317" "admin:password")

for cred in "${QUICK_CREDS[@]}"; do
    user=$(echo $cred | cut -d: -f1)
    pass=$(echo $cred | cut -d: -f2)
    echo -n "  $cred... "
    if timeout 5 smbclient -L //$TARGET -U "$user%$pass" &>/dev/null; then
        echo -e "${GREEN}VALIDE${NC}"
        echo "$cred" > quick_creds_found.txt
    else
        echo -e "${RED}INVALIDE${NC}"
    fi
done

# Test 5: DNS et temps
echo -n "Configuration DNS... "
if grep -q "$TARGET $DOMAIN" /etc/hosts; then
    echo -e "${GREEN}CONFIGURÉ${NC}"
else
    echo -e "${YELLOW}MANQUANT${NC}"
    echo "Ajout: echo '$TARGET $DOMAIN' >> /etc/hosts"
fi

echo -n "Sync Kerberos... "
if sudo sntp -sS $DOMAIN &>/dev/null; then
    echo -e "${GREEN}OK${NC}"
else
    echo -e "${RED}ÉCHEC${NC}"
fi

echo ""
echo "Tests terminés. Vérifiez quick_creds_found.txt pour les credentials valides."
