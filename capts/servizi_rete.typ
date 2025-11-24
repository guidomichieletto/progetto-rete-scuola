= Servizi di Rete
In questa sezione vengono descritti i principali servizi di rete da implementare.

== Active Directory
La rete utilizzerà Active Directory per la gestione centralizzata degli utenti e delle risorse. Sul server principlae sarà ospitata una macchina virtuale Windows Server che sarà configurato come controller di dominio, permettendo l'autenticazione e l'autorizzazione degli utenti all'interno della rete scolastica. Saranno creati gruppi di utenti per la gestione delle autorizzazioni.

== DHCP
Il servizio DHCP (Dynamic Host Configuration Protocol) sarà gestito dal server centrale tramite Windows Server. Questo servizio assegnerà automaticamente gli indirizzi IP ai dispositivi connessi alla rete. Il router principale si occuperà di inoltrare le richieste DHCP al server tramite la configurazione di DHCP Relay.

== DNS
Il servizio DNS (Domain Name System) sarà anch'esso gestito dal server Windows tramite l'integrazione con Active Directory. Il server DNS risolverà i nomi di dominio interni alla rete scolastica, facilitando l'accesso alle risorse condivise.

== Radius
Per la gestione dell'autenticazione tramite 802.1X sulle reti cablate e Wi-Fi, sarà implementato un server RADIUS utilizzando Windows Server con il ruolo Network Policy Server (NPS). Questo server autenticherà gli utenti che tenteranno di connettersi alla rete, garantendo un accesso sicuro e permettendo la tracciabilità del traffico.

#pagebreak()