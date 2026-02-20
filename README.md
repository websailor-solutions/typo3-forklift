# TYPO3 Forklift

Docker Images mit diversen PHP Versionen fürs einfache und schnelle Deployment einer TYPO3 Website.

Installiert sind Node (24 LTS) für Frontend Builds, Composer, TYPO3 Surf (v3.6) und Deployer (v7.5).

## Aktuelle PHP Versionen:

- 8.3-alpine
- 8.4-alpine
- 8.5-alpine

## Verwendung in der Gitlab CI/CD:

```yaml
build:typo3:
  stage: Build
  image: ghcr.io/websailor-solutions/typo3-forklift:8.4-alpine
```

## Anleitung fürs Hochladen in GitHub:

In Github unter `Settings` > `Developer settings` > `Personal access tokens` einen Token mit min. `write:packages` erstellen.

Danach in der Github Container Registry anmelden mit:

```shell
echo "<github-token>" | docker login ghcr.io -u <github-user> --password-stdin
```

Und dann einfach mit `./build.sh` alle Images bauen und pushen oder nur einzelne Versionen mit z.B.

```shell
./build.sh 8.3 alpine
```
