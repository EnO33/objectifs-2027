# Objectifs 2027

Ma liste d'objectifs pour 2027 : une petite application web pensée pour l'iPhone, écrite en
[Blood](https://github.com/anomalyco/blood) avec
[blood-web](https://github.com/anomalyco/blood-web).

- Ajouter, cocher et supprimer un objectif, avec un compteur de progression.
- La liste est enregistrée sur l'appareil (`localStorage`) : rien n'est envoyé ailleurs.
- Interface sombre, pensée d'abord pour le mobile.
- Site entièrement statique : une page HTML, une feuille de style, l'application compilée en
  WebAssembly et le runtime JavaScript de blood-web. Aucun autre script, aucun serveur.

## Organisation

- `app/` : le paquet `objectifs`, sans accès au système ni au réseau.
  - `goals.blood` : la liste d'objectifs et ses règles.
  - `storage.blood` : le format de sauvegarde (un tableau JSON).
  - `app.blood` : l'état, les messages et la vue de l'application.
- `wasm/` : le paquet `objectifs.wasm`, le point d'entrée WebAssembly appelé par le navigateur.
- `site/` : le paquet `objectifs.site`, qui génère le site statique, avec sa feuille de style
  (`styles.css`) et ses fichiers publics (`public/`).

## Développement

Il faut [Blood 0.0.29](https://github.com/anomalyco/blood#get-started) (la version est fixée
dans `workspace.blood`) et Clang 16 ou plus récent.

```sh
blood check --all-errors
blood lint
blood test
```

Pour construire le site dans `dist/`, il faut en plus `wasm-ld` (paquet `lld`) :

```sh
./build.sh
```

`dist/` se sert alors avec n'importe quel serveur de fichiers statiques, par exemple
`python3 -m http.server -d dist`.

Ces vérifications et la construction du site tournent aussi sur chaque pull request.

## Déploiement

Chaque merge sur `main` publie le site sur GitHub Pages (workflow `.github/workflows/ci.yml`),
à l'adresse <https://eno33.github.io/objectifs-2027/>. Dans les réglages du dépôt,
*Pages > Build and deployment > Source* doit valoir *GitHub Actions*.

Un site de projet GitHub Pages est servi sous le nom du dépôt : le workflow passe donc ce
chemin à `./build.sh /objectifs-2027`, et toutes les adresses du site sont générées avec ce
préfixe.

## Mettre à jour les dépendances

blood-web n'a pas encore de version publiée : il est fixé à un commit (`rev`) dans les trois
`package.blood`. Pour en changer, remplacer ce `rev` partout puis lancer `blood pkg lock`.
Pour changer de version de Blood, modifier `toolchain` dans `workspace.blood` ainsi que
`BLOOD_VERSION` et `BLOOD_SHA256` dans le workflow.
