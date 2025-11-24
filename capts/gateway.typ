= Progetto del gateway
Il gateway di rete sarà realizzato utilizzando un dispositivo Ubiquiti Dream Machine Pro, che integra funzionalità di router, firewall, centralino VoIP e controller per la gestione della rete Wi-Fi. Questo dispositivo offre elevate prestazioni e una gestione centralizzata della rete, semplificando l'amministrazione e il monitoraggio delle risorse di rete.

== Connessione alla rete WAN
La connessione alla rete WAN sarà eseguita tramite collegamento in rame al router fornito dall'ISP (Internet Service Provider). Sarà configurato un IP pubblico statico con la configurazione fornita, solitamente con submask /30.

== Configurazione del router
Il router integrato nella Ubiquiti Dream Machine Pro sarà configurato per gestire il traffico tra la rete interna della scuola e la rete WAN. Saranno implementate le seguenti funzionalità:
- *NAT (Network Address Translation)*: per permettere ai dispositivi della rete interna di accedere a Internet utilizzando un unico indirizzo IP pubblico.
- *Firewall*: per proteggere la rete interna da accessi non autorizzati e minacce esterne, con regole specifiche per consentire solo il traffico necessario. Inoltre, il traffico tra le diverse sottoreti interne sarà regolamentato per garantire la sicurezza e l'isolamento dei dati.
- *VPN (Virtual Private Network)*: per permettere l'accesso sicuro alla rete interna da parte del personale autorizzato, anche quando si trovano fuori sede.

== Rilevamento e prevenzione delle intrusioni (IDS/IPS)
Il gateway sarà configurato con funzionalità di rilevamento e prevenzione delle intrusioni (IDS/IPS) per monitorare il traffico di rete e identificare potenziali minacce. Questo sistema analizzerà i pacchetti di dati in transito e bloccherà automaticamente quelli sospetti, contribuendo a mantenere la sicurezza della rete scolastica.  

#pagebreak()