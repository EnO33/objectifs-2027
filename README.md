# Objectifs 2027

Ma liste d'objectifs pour 2027 : une petite application web pensée pour l'iPhone, écrite en
[Blood](https://github.com/anomalyco/blood) avec
[blood-web](https://github.com/anomalyco/blood-web).

- Ajouter, cocher et supprimer un objectif, avec un compteur de progression.
- La liste est enregistrée sur l'appareil (`localStorage`) : rien n'est envoyé ailleurs.

## Organisation

- `app/` : le paquet `objectifs`, sans accès au système ni au réseau.
  - `goals.blood` : la liste d'objectifs et ses règles.
  - `storage.blood` : le format de sauvegarde (un tableau JSON).
  - `app.blood` : l'état, les messages et la vue de l'application.

## Développement

Il faut [Blood 0.0.29](https://github.com/anomalyco/blood#get-started) (la version est fixée
dans `workspace.blood`) et Clang 16 ou plus récent.

```sh
blood check --all-errors
blood lint
blood test
```

Ces trois commandes tournent aussi sur chaque pull request.
