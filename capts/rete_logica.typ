= Progetto della rete logica
Per realizzare la rete logica saranno utilizzate soluzioni per garantire la sicurezza, la qualità del servizio (QoS) e la disponibilità dei servizi.

== VLAN
Per separare il traffico di rete tra le diverse aree funzionali della scuola, saranno implementate le seguenti VLAN:
- *VLAN 10 - Amministrativa*: per il personale amministrativo e dirigente, con accesso a risorse sensibili e servizi interni offerti dal server.
- *VLAN 20 - Docenti*: per il personale docente, con accesso ad eventuali risorse didattiche e servizi interni.
- *VLAN 30 - Studenti*: per gli studenti, con accesso limitato ad eventuali risorse didattiche e a Internet.
- *VLAN 40 - Ospiti*: per i visitatori, con accesso limitato a Internet e senza accesso alle risorse interne della scuola.
- *VLAN 50 - VoIP*: per il traffico voce, garantendo la qualità del servizio per le comunicazioni telefoniche.
- *VLAN 100 - Management*: per la gestione e il monitoraggio dei dispositivi di rete.
Tutte le VLAN elencate saranno isolate tra loro per garantire la sicurezza della rete e prevenire accessi non autorizzati.

== Indirizzamento IP
Di seguito si propone un piano di indirizzamento IP delle varie VLAN:
#table(
  columns: 4,
  [*VLAN*], [*Nome*], [*Indirizzo di rete*], [*Range DHCP*],
  [10], [Amministrativa], [192.168.10.0/24], [192.168.10.50-192.168.10.210],
  [20], [Docenti], [192.168.20.0/24], [192.168.20.50-192.168.20.210],
  [30], [Studenti], [192.168.30.0/24], [192.168.30.50-192.168.30.210],
  [40], [Ospiti], [192.168.40.0/24], [192.168.40.50-192.168.40.210],
  [50], [VoIP], [192.168.50.0/24], [192.168.50.50-192.168.50.210],
  [100], [Management], [192.168.100.0/24], [No DHCP]
)
Tutte le VLAN utilizzeranno il server centrale per la gestione del DHCP, con esclusione della VLAN di management che avrà indirizzi IP statici per i dispositivi di rete.

#pagebreak()