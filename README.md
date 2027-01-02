# Shortly

URL-Shortener-REST-API auf AWS, bereitgestellt mit Terraform und automatisierter CI/CD-Pipeline über GitHub Actions.

## Team & Phasen-Rotation

| Mitglied | Name | Phase 1 (Skeleton) | Phase 2 (Features) | Phase 3 (Delivery & Ops) | Phase 4 (Hardening & Doku) |
| --- | --- | --- | --- | --- | --- |
| A | Romuale | Anwendung | Infrastruktur | Pipeline | Alle |
| B | Danielle| Pipeline | Anwendung | Infrastruktur | Alle |
| C | Wright | Infrastruktur | Pipeline | Anwendung | Alle |

## Dokumentationsstruktur

> Die Abschnitte werden schrittweise ergänzt, sobald die jeweilige Komponente tatsächlich umgesetzt und verifiziert wurde.

1. **Anwendung & Problemstellung** – siehe Abschnitt unten *(Phase-1-Stub; Phase 4 final)*
2. **Architektur** – *geplant (Phase 1 Skizze / Phase 4 final)*
3. **Delivery-Prozess (CI/CD & Quality Gates)** – *geplant (Phase 1 Stub / Phase 4 final)*
4. **Lokale Entwicklung** – *geplant (Phase 3 / Phase 4)*
5. **Deployment & Betrieb (Terraform, Kosten, Logs & Einschränkungen)** – *geplant (Phase 3 / Phase 4)*

Die vereinbarten Schnittstellen-Verträge folgen in `docs/contracts.md` (`K5`).

## 1. Anwendung & Problemstellung

*(Phase-1-Stub – Romuale)*

Shortly verkürzt lange URLs über eine zustandslose REST-API auf kurze Codes und leitet Aufrufe per HTTP-Redirect weiter.

**Umgesetzter Stand (Phase 1 – Walking Skeleton):**
- **Basis:** Java `21`, Spring Boot `3.5.16` (`spring-boot-starter-web`, `spring-boot-starter-actuator`, `spring-boot-starter-test`) und eingecheckter Maven Wrapper (`./mvnw`).
- **Laufzeit & Health-Endpunkt:** `com.shortly.ShortlyApplication` lauscht auf Port `8080` (`src/main/resources/application.yml`). Aktuell ist gezielt nur `GET /actuator/health` exponiert (`200` / `{"status":"UP"}`); andere Actuator-Endpunkte wie `/actuator/env` bleiben deaktiviert (`404`).
- **Build & Tests:** Einheitlicher Befehl `./mvnw verify` mit Maven Surefire (Unit-Tests, aktuell `HealthEndpointTest` mit `MockMvc`), Maven Failsafe (vorbereitet für `*IT`-Integrationstests) und JaCoCo `0.8.16` (Coverage-Report).
- **Container:** Zweistufiges Multi-Stage-`Dockerfile` im Repo-Root (`eclipse-temurin:21-jdk` → `eclipse-temurin:21-jre-alpine`), läuft als Non-Root-Benutzer `shortly` auf Port `8080` (Bauanleitung in [`docs/container.md`](docs/container.md)).

**Noch offen (Phase 2):** Fachliche Endpunkte (`POST /api/links`, `GET /{code}`, `GET /api/links/{code}/stats`), Base62-Code-Generierung, URL-Validierung sowie die DynamoDB-Anbindung (`links`-Tabelle gemäß [`docs/contracts.md`](docs/contracts.md)).

## Release

- Aktuelles Release-Tag: *ausstehend (`v1.0.0` geplant in Phase 4)*

