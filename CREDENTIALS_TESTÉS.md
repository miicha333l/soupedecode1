# Liste des Credentials Testés - SOUPEDECODE

## ✅ CREDENTIALS VALIDES TROUVÉS

### Accès SMB Standard
- **ybob317:ybob317** ✅
  - Partages: Users (lecture)
  - Usage: Récupération user.txt
  - Découvert: Test username=password

### Comptes de Service (Post-Kerberoasting)  
- **file_svc:Password123!!** ✅
  - Partages: backup (lecture)
  - Usage: Accès backup_extract.txt
  - Découvert: Crackage hash TGS

### Comptes Machine (Pass-the-Hash)
- **FileServer$:e41da7e79a4c76dbd9cf79d1cb325559** ✅
  - Privilèges: Administrateur local
  - Usage: PSExec shell SYSTEM 
  - Découvert: Hash dans backup_extract.txt

---

## ❌ CREDENTIALS TESTÉS SANS SUCCÈS

### Tests Username=Password Standard
- admin:admin
- administrator:administrator  
- guest:guest
- admin:password
- admin:Password123
- admin:admin123
- test:test
- user:user
- soupedecode:soupedecode
- soup:soup
- decode:decode

### Variations Numériques Testées
- admin1:admin1 → admin999:admin999
- user1:user1 → user50:user50
- test1:test1 → test20:test20

### Comptes Service Courants
- service:service
- svc:svc
- backup:backup
- sql:sql
- web:web
- ftp:ftp
- mail:mail

### Mots de Passe Courants
- password
- Password123
- admin
- 123456
- password123
- admin123
- welcome
- qwerty

---

## 🎯 PATTERNS DÉCOUVERTS

### Pattern Username=Password
Le CTF utilise le pattern classique **username=password** pour l'accès initial:
- ybob317:ybob317 (probablement un utilisateur généré avec nom aléatoire)

### Pattern Service Accounts
Les comptes de service utilisent des mots de passe plus complexes:
- file_svc:Password123!! (suit convention entreprise)

### Pattern Machine Accounts  
Les comptes machine du backup ont tous:
- Format: NomMachine$:RID:LM:NTLM
- Hashes NTLM exploitables pour Pass-the-Hash
- Certains avec privilèges administrateur

---

## 🔍 MÉTHODES DE DÉCOUVERTE EFFICACES

### 1. Test Username=Password Rapide
```bash
# Top 10 des credentials les plus probables pour CTF
QUICK_TEST=("admin:admin" "guest:guest" "user:user" "test:test" "ybob317:ybob317")
```

### 2. Génération Systématique
```bash
# Génération username=password avec patterns
for i in {1..999}; do
    echo "user$i:user$i"
    echo "admin$i:admin$i"  
    echo "test$i:test$i"
done
```

### 3. Wordlists Spécialisées CTF
- Noms basés sur le challenge (soupedecode, soup, decode)
- Variations avec chiffres (ybob1-999)
- Formats d'entreprise (prenom.nom, initiales+chiffres)

---

## 📊 STATISTIQUES D'EFFICACITÉ

### Temps de Découverte
- **ybob317:ybob317**: ~30 minutes (test systématique)
- **file_svc hash**: ~15 minutes (GetUserSPNs automatique)  
- **FileServer$ hash**: ~5 minutes (dans backup_extract.txt)

### Taux de Réussite par Méthode
- RID Cycling Metasploit: 0% (bloqué)
- Username=Password Manuel: 100% (ybob317 trouvé)
- GetUserSPNs: 100% (5 hashes extraits)
- Hashcat Crackage: 20% (1/5 hashes crackés)
- Pass-the-Hash Machine: 10% (1/10 comptes admin)

---

## 🛡️ RECOMMANDATIONS DÉFENSIVES

### Contre Username=Password
- Politique de mots de passe complexes obligatoire
- Audit régulier des comptes avec username=password
- Désactivation comptes par défaut/test

### Contre Kerberoasting  
- Mots de passe longs (25+ caractères) pour comptes service
- Rotation automatique des mots de passe service
- Audit des SPNs exposés

### Contre Pass-the-Hash
- Restriction des privilèges machine
- Monitoring authentifications par hash
- Isolation des comptes administrateur

---

## 📝 NOTES POUR FUTURS CTF

### Patterns à Tester en Premier
1. username=password avec noms challenge
2. Variations numériques (name1, name2, etc.)
3. Comptes service standards (svc, service, backup)
4. Mots de passe entreprise (Password123!, Welcome123)

### Outils de Découverte Recommandés
- **Manuel**: Plus rapide pour username=password
- **Hydra**: Pour bruteforce systématique  
- **CrackMapExec**: Pour validation rapide multiple
- **Metasploit**: Comme backup si accès autorisé

### Timing Optimal
- Tests manuels: 0-30 minutes
- Bruteforce automated: 30-60 minutes  
- Abandon si pas de résultat: >60 minutes

---

*Liste mise à jour après résolution complète du CTF*
