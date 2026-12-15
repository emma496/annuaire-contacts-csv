# Mini-projet DevOps – Annuaire de contacts 

## Équipe
- zehhar djihene

## Dépôt
https://github.com/emma496/annuaire-contacts-csv

## Description
Application Flask de gestion de contacts (stockage CSV), containerisée avec Docker
et déployée via un pipeline GitHub Actions (Build, Test, Deploy).

## Utilisation locale
```bash
pip install -r requirements.txt
pytest
docker build -t annuaire-contacts .
docker run -d --name annuaire -p 5000:5000 -v contacts_data:/data annuaire-contacts
```
Puis ouvrir http://localhost:5000. Le fichier `contacts.csv` est stocké dans le
volume `contacts_data` (monté sur `/data`), ce qui préserve les contacts après
suppression du conteneur.

## Pipeline CI/CD
1. **Build** : construction de l'image et publication sur GHCR
2. **Test** : exécution de pytest
3. **Deploy** : pull de l'image, démarrage avec volume, vérification sur le port 5000

## Captures d'écran
![Pipeline](docs/pipeline.PNG)
![Registre](docs/registry.PNG)
![Application](docs/app.PNG)
