# Netzwerkkosten und Architekturentscheidungen

## NAT Gateway

Die Netzwerkinfrastruktur von Shortly verwendet ein einzelnes NAT Gateway in einem öffentlichen Subnetz. Beide privaten Subnetze nutzen dieses Gateway für ausgehende Verbindungen, insbesondere für das Abrufen von Container-Images aus Amazon ECR und die Übertragung von Anwendungslogs an Amazon CloudWatch.

Durch den Einsatz eines einzelnen NAT Gateways anstelle eines Gateways pro Availability Zone werden die laufenden Infrastrukturkosten reduziert.

## Kostenübersicht

| Ressource | Kostenmodell |
|---|---|
| VPC | Keine zusätzlichen Grundgebühren |
| Subnetze | Keine zusätzlichen Grundgebühren |
| Route Tables | Keine zusätzlichen Grundgebühren |
| Internet Gateway | Keine zusätzlichen Grundgebühren |
| NAT Gateway | Stunden- und datenabhängige Gebühren |
| Elastic IP | Gebühren für öffentliche IPv4-Adressen |
| DynamoDB Gateway Endpoint | Keine zusätzlichen Endpoint-Gebühren |

## Trade-off: Kosten und Verfügbarkeit

Die Verwendung eines einzelnen NAT Gateways stellt einen Kompromiss zwischen Kosten und Hochverfügbarkeit dar.

**Vorteile:**

- Reduzierte laufende Infrastrukturkosten.
- Geringerer Verwaltungsaufwand.
- Ausreichend für die Entwicklungs- und Testumgebung des Semesterprojekts.

**Nachteile:**

- Abhängigkeit von einer einzelnen Availability Zone für ausgehende Internetverbindungen.
- Mögliche zusätzliche Kosten durch zonenübergreifenden Datenverkehr.
- Eingeschränkte Ausfallsicherheit bei einem Ausfall des NAT Gateways oder seiner Availability Zone.

Für eine produktive Umgebung mit höheren Verfügbarkeitsanforderungen wäre ein NAT Gateway pro Availability Zone empfehlenswert.

## DynamoDB Gateway Endpoint

Der DynamoDB Gateway Endpoint ermöglicht den Zugriff auf DynamoDB aus beiden privaten Subnetzen, ohne den Datenverkehr über das NAT Gateway zu leiten.

Dadurch werden NAT-Datenverarbeitungskosten für DynamoDB-Zugriffe vermieden. Gleichzeitig ist für diese Kommunikation kein öffentlicher Internetzugang erforderlich.

Die Nutzung von DynamoDB selbst kann weiterhin Kosten verursachen.

## Kostenkontrolle im AWS Learner Lab

Zur Schonung des verfügbaren Budgets werden nicht benötigte Ressourcen nach Abschluss der Testphase mit `terraform destroy` entfernt. Dies ist insbesondere für das NAT Gateway und die öffentliche IPv4-Adresse relevant, da diese auch ohne aktiven Anwendungsdatenverkehr laufende Kosten verursachen können.
