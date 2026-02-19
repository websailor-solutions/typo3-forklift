# TYPO3 Forklift

Docker Images in diversen PHP Versionen fürs Deployment einer TYPO3 Website. Entweder mit Surf, Deployer oder Custom.

## Aktuelle PHP Versionen:

- 8.3-alpine
- 8.4-alpine

## Anleitung fürs Hochladen in GitHub:

In Github unter `Settings` > `Developer settings` > `Personal access tokens` einen Token mit min. `write:packages` erstellen.

Danach in der Github Container Registry anmelden mit:

```shell
echo "<github-token>" | docker login ghcr.io -u <github-user> --password-stdin
```

Danach einfach mit `./build.sh` alle Images bauen und pushen oder einzelne mit z.B.

```shell
./build.sh 8.3 alpine
```
