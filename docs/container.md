# Container bauen und lokal starten

Das `Dockerfile` im Repository-Root nutzt einen zweistufigen Build (**Multi-Stage**):
1. **Build-Stage (`eclipse-temurin:21-jdk`):** Lädt Maven-Abhängigkeiten über `./mvnw` und baut die ausführbare Spring-Boot-JAR (`./mvnw package -DskipTests -B`).
2. **Runtime-Stage (`eclipse-temurin:21-jre-alpine`):** Enthält nur die JRE 21 und die fertige `app.jar` (ohne Compiler und Quellcode) und läuft als unprivilegierter Benutzer `shortly` auf Port `8080`.

## Image bauen

```bash
docker build -t shortly:local .
```

## Container starten und prüfen

```bash
docker run -d --rm -p 8080:8080 --name shortly-test shortly:local
curl -i http://localhost:8080/actuator/health
docker exec shortly-test whoami
docker stop shortly-test
```

Erwartete Ergebnisse:
- `/actuator/health` antwortet mit HTTP `200` und `{"status":"UP"}`.
- `whoami` gibt `shortly` zurück (kein `root`).
