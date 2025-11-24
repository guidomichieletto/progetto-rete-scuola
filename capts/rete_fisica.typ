= Progetto della rete fisica
Si descrivono di seguito gli aspetti relativi alla realizzazione della rete fisica. La mappa dettagliata è disponibile nell'allegato A.

== Analisi delle esigenze
Per garantire una copertura completa e affidabile della rete all'interno della scuola, sono stati identificati i seguenti requisiti:
- n.2 TO per ogni aula
- n.8 TO per la sala insegnanti
- n.6 TO per ogni ufficio amministrativo (3 postazioni stimate per ufficio)
- n.2 TO per l'ufficio del DS
- n.40 TO per il laboratorio di informatica
- n.3 AP per piano
- n.2 TO per corridoio per l'installazione delle fotocopiatrici
- n.2 TO per la portineria
I punti di accesso sono 2 per ogni postazione per connettere il PC e un eventuale telefono VoIP nel caso degli uffici o la LIM nelle aule.

== Armadi rack
Gli armadi rack da 19" per l'installazione dei principali dispositivi di rete saranno installati nei 3 locali tecnici della scuola.
- *Rack A*: Locale tecnico di fianco ai bagni al piano terra
- *Rack B*: Locale tecnico del laboratorio di informatica
- *Rack C*: Locale tecnico del primo piano

== Cablaggio strutturato
Il cablaggio strutturato sarà realizzato secondo la tipologia a *Stella estesa*, come nodo principale il Rack A e gli altri due come secondari. Come mezzi trasmissivi saranno utilizzati:
- *Dorsali in fibra ottica*: collegamenti tra gli armadi A e B e tra A e C utilizzando cavi in fibra ottica multimodale per garantire alte prestazioni e bassa latenza.
- *Cavi in rame Cat6 UTP*: per le connessioni dalle prese utente (TO) e dagli access point (AP) ai rispettivi rack. Vista la distanza massima di 90 metri tra le prese e i rack, il cablaggio in rame è sufficiente senza necessitare di ulteriori accorgimenti. Cablaggio con schema T568B. Visto l'ambiente privo di interferenze elettromagnetiche, si è scelto di utilizzare cavi UTP (Unshielded Twisted Pair) per ridurre i costi senza compromettere le prestazioni.
Se non già presenti canaline dedicate per il cablaggio rete, saranno installate nuove canaline in PVC lungo i corridoi e le pareti per garantire il corretto funzionamento dei supporti di rete, evitando interferenze con l'impianto elettrico.

== Dispositivi di rete
Si propongono i seguenti dispositivi di rete:
#table(
  columns: 4,
  [*Posizione*], [*Nome*], [*Quantità*], [*Note*],
  [Rack A], [Ubiquiti Dream Machine Pro], [1], [Router principale],
  [Rack A], [Ubiquiti Switch Pro 48 PoE], [1], [Switch rack e p. terra],
  [Rack A], [HPE ProLiant DL320 Gen11], [1], [Server centrale],
  [Rack A], [APC Smart-UPS 1500VA], [1], [Gruppo di continuità],
  [Rack B], [Ubiquiti Switch Pro 48], [1], [Switch laboratorio],
  [Rack C], [Ubiquiti Switch Pro 48 PoE], [1], [Switch primo piano],
  [Corridoi], [Ubiquiti U7 Pro], [6], [Access Point Wi-Fi 7]
)
Come dispositivi di supporto per ogni armadio saranno installati patch panel da 24 o 48 porte con relativi frutti a seconda del numero di connessioni previste per ogni rack, oltre a ciabatte di alimentazione dedicate per i dispositivi di rete.

== Rete Wi-Fi
=== Positzionamento degli Access Point (AP)
Come elencato nei dispositivi di rete, per realizzare la rete Wi-Fi si propongono n.6 access point Ubiquiti U7 Pro, da posizionare nella quantità di 3 per piano, in modo da garantire una copertura ottimale in tutti i locali della scuola. Gli AP proposti offrono una copertura di 140$m^2$ ciascuno. Nell'Allegato B sono riportate le mappe di copertura per i segnali a 2,4GHz.
=== Configurazione degli SSID
Saranno configurati più SSID (Signal Set Identifier) per separare il traffico tra la rete amministrativa, didattica e ospiti, garantendo così una maggiore sicurezza e qualità del servizio (QoS). In particolare si prevedono i seguenti SSID:
- *Wifi-Docenti*: per il personale docente e amministrativo, con accesso alle risorse interne della scuola.
- *Wifi-Studenti*: per gli studenti, con accesso limitato alle risorse didattiche.
- *Wifi-Ospiti*: per i visitatori, con accesso limitato a Internet e senza accesso alle risorse interne della scuola.
=== Sicurezza
Ogni rete sarà protetta con protocollo WPA3-Enterprise per garantire un accesso sicuro e la tracciabilità degli utenti. Sarà implementato un sistema di autenticazione centralizzato tramite il server centrale con protocollo RADIUS per gestire gli accessi alla rete Wi-Fi.
=== Monitoraggio e gestione
La rete Wi-Fi sarà monitorata e gestita tramite il controller integrato nella Ubiquiti Dream Machine Pro, permettendo di analizzare le prestazioni della rete, identificare eventuali problemi e ottimizzare la configurazione degli AP in tempo reale.

#pagebreak()