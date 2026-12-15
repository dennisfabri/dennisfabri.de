---
layout: post
title: Abkündigung von AlphaServer – Nachfolger AlphaTiming
date: 2026-11-07 06:00
category: JAuswertung
author: Dennis Fabri
tags: [JAuswertung]
summary: 
---

Bereits vor Jahren habe ich die Software [AlphaServer](/jauswertung/alphaserver.html) als Auslaufmodell gekennzeichnet und möchte die Software Ende 2027 einstellen. Ab Anfang 2027 wird die Software [AlphaTiming](/jauswertung/alphatiming.html) mit JAuswertung ausgeliefert, der designierte Nachfolger von AlphaServer.

<!--more-->

In den vergangenen Jahren habe ich viel Zeit in eine Software namens AlphaTimer gesteckt. Diese habe ich bisher nur im Quelltext veröffentlicht. Auf dieser Basis wurde eine deutlich stabilere Implementierung zur Anbindung von Omega-Zeitmessanlagen umgesetzt. Diese Software war aber als Hintergrunddienst und insbesondere für den Einsatz auf Einplatinencomputern ausgelegt. Dieser Fokus ist nach meiner heutigen Einschätzung nicht zielführend. Daher gibt es jetzt die Software AlphaTiming.

![AlphaTiming](/assets/img/alphatiming/alphatiming.png){: .img-fluid}

AlphaTiming ist wie AlphaServer eine Software mit grafischer Benutzeroberfläche, die allerdings den Unterbau von AlphaTimer und damit die Verbesserungen vieler Jahre enthält. Auch ist die Oberfläche von Grund auf neu gestaltet und enthält eine Reihe von Verbesserungen gegenüber AlphaServer:

- Die Darstellung orientiert sich an JAuswertung und fügt sich damit in das Bedienkonzept ein.
- Es können sowohl serielle Schnittstellen direkt am PC als auch über Netzwerk-Boxen angesteuert werden.
- Ein Indikator zeigt an, wenn Pings von der Zeitmessanlage empfangen werden. So wird kontinuierlich die Verbindung zur Zeitmessanlage signalisiert.
- Der aktuelle sowie der vorherige Lauf werden angezeigt und live inkl. Zwischenzeiten aktualisiert.
- Der zeitliche Ablauf über alle Läufe (Start & Ende) wird protokolliert.

Für JAuswertung ändert sich dabei nichts: AlphaServer und AlphaTiming werden identisch angebunden.
