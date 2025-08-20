# TYPO3 Forklift

Docker Images in diversen PHP Versionen fürs Deployment einer TYPO3 Website. Entweder mit Surf, Deployer oder Custom.

## Aktuelle PHP Versionen:

- 8.3-alpine
- 8.4-alpine

## Anleitung fürs Hochladen ins Gitlab:

Im Gitlab unter `User settings` einen `Access tokens` mit min. `read_registry,write_registry` erstellen, wobei `api` eigentlich auch ausreichen sollte.

Danach im Gitlab Docker Hub anmelden mit:

```shell
echo "TOKEN" | docker login gitlab.websailor.io:5050 -u USERNAME --password-stdin
```

Wichtig ist hier der Port `:5050`, da die Anmeldung sonst an einem anderen Endpoint passiert!

Danach einfach mit `./build.sh` alle Images bauen und pushen oder einzelne mit z.B.

```shell
./build.sh 8.3 alpine
```
