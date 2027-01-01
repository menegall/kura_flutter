# Kura - Guida all'Installazione e all'Uso

Benvenuto nella **Kura**, l'applicazione ideata per supportare i curatori (amministratori di sostegno) nella gestione giornaliera delle attività, nel calcolo delle ore lavorate e nel rimborso spese per i propri pupilli.
Questa guida ti spiegherà in modo semplice come aprire e installare l'applicazione sul tuo computer o sul tuo telefono e come utilizzarla passo dopo passo.

---

## 📦 Come Aprire e Installare l'Applicazione
Kura si usa direttamente dal sito, su computer, Android e iPhone:

### 👉 **https://kura-time.pages.dev**

Non serve più scaricare file dalla pagina Releases di GitHub. Puoi usare Kura nel browser oppure installarla, per aprirla dalla sua icona come le altre app. Gli aggiornamenti arrivano dal sito: quando c'è una nuova versione, un avviso nell'app ti invita ad aggiornare.

### 💻 Computer (Windows o Mac)
1. Apri il sito con **Chrome** o **Edge**.
2. Clicca su **Installa** nell'avviso in alto, oppure sull'icona di installazione nella barra degli indirizzi.
3. Su Mac con **Safari**, scegli invece **File › Aggiungi al Dock**.

### 📱 Android
1. Apri il sito con **Chrome**.
2. Tocca **Installa** nell'avviso in alto. Se non compare, apri il menu **⋮** e scegli **Installa app** o **Aggiungi a schermata Home**.

### 📱 iPhone e iPad
1. Apri il sito con **Safari**.
2. Tocca **Condividi** (il quadrato con la freccia in su) e poi **Aggiungi alla schermata Home**.
3. Al primo avvio dall'icona ti verrà chiesto di accedere ancora una volta.

---
## 📖 Manuale d'Uso dell'Applicazione
### 1. Primo Accesso e Registrazione
- **Registrazione (Signup)**: Se è la prima volta che usi l'app, clicca su "Registrati", inserisci la tua email, una password a tua scelta e il tuo **Nome e Cognome** (quest'ultimo verrà usato per firmare i report PDF).
- **Accesso Persistente**: Una volta effettuato l'accesso, l'applicazione si ricorderà di te. Non dovrai inserire la password ogni volta che la apri.
---
### 2. Gestione dei Pupilli (La Schermata Principale)
La schermata iniziale mostra l'elenco dei tuoi pupilli attualmente seguiti.
- **Aggiungere un Pupillo**: Se la lista è vuota, clicca sul pulsante "Aggiungi il tuo primo pupillo". Inserisci:
  - Il **Nome** del pupillo.
  - Il **Budget massimo di ore** concordato all'anno.
  - La **Tariffa oraria** (in CHF).
  - La **Tariffa chilometrica** per i rimborsi di viaggio (in CHF).
- **Progresso Visivo**: Sotto il nome di ciascun pupillo vedrai una barra colorata che mostra a colpo d'occhio quante ore hai già lavorato nell'**anno corrente** rispetto al budget massimo disponibile, e quante ore rimangono libere.
---
### 3. Registrazione di una Nuova Attività (Prestazione)
Cliccando su un pupillo nella pagina principale, entrerai nel suo dettaglio dove potrai premere il pulsante **"Aggiungi Attività"**.
Nel modulo che si aprirà, puoi registrare la prestazione compilando i campi:
- **Data**: Impostata automaticamente su oggi, ma modificabile cliccando sul calendario.
- **Tipo di Attività**: Scegli tra *Telefonata, Trasferta, Lettera/Email, Incontro con il Pupillo, Incontro Varie o Altro*.
- **Campi dinamici a seconda della scelta**:
  - Se selezioni **Trasferta**: l'app ti chiederà di inserire sia il **tempo impiegato** (in ore) che i **chilometri percorsi** (km).
  - Se selezioni **Lettera/Email**: potrai inserire il tempo impiegato e l'eventuale **costo del francobollo** (in CHF).
  - Per gli altri tipi di attività (es: Telefonata, Incontri), dovrai inserire solo il **tempo impiegato** (in ore).
- **Descrizione / Note**: Uno spazio in cui inserire note dettagliate sull'attività svolta (es. "Colloquio telefonico con il medico curante").
---
### 4. Statistiche e Calcolo dei Rimborsi
Dalla scheda **Statistiche** del menu (in basso sul telefono, a sinistra sugli schermi larghi) puoi consultare ore e importi:
- **Seleziona il Pupillo**: Scegli di quale pupillo analizzare i dati.
- **Filtro Temporale**: Scegli se vedere i dati di un **singolo Giorno**, di un **Mese** specifico, di un intero **Anno** o di un **Periodo** a scelta, indicando le date *Dal* e *Al* (entrambe incluse).
- **Ordinamento**: Clicca sul pulsante freccia ($\uparrow$/$\downarrow$) per ordinare le prestazioni dalle più recenti alle più vecchie, o viceversa.
- **Dettaglio**: Puoi cliccare su una singola prestazione nell'elenco in basso per vederne i dettagli completi o rileggere le note associate.
---
### 5. Esportare in PDF e CSV
L'esportazione si trova nella scheda **Statistiche** e riguarda sempre **il pupillo e il periodo selezionati**:
1. Scegli il **pupillo**.
2. Scegli il **periodo**: Giorno, Mese, Anno oppure Periodo con le date *Dal* e *Al*.
3. Controlla il riepilogo, poi premi **Esporta PDF** o **Esporta CSV**. I pulsanti compaiono solo se nel periodo c'è almeno un'attività.

**PDF: il rendiconto pronto da stampare o inviare.** È un documento in formato A4 che contiene:
- il **Riepilogo Finanziario in CHF**: ore per tariffa oraria, chilometri per tariffa chilometrica, francobolli, altre spese e **totale complessivo da fatturare**;
- le ore divise per categoria;
- la tabella cronologica di tutte le prestazioni.

Quando il PDF è pronto si apre per la stampa o la visualizzazione: da lì puoi stamparlo o salvarlo, e poi inviarlo ad esempio all'autorità o ai familiari.

**CSV: i dati da elaborare in un foglio di calcolo.** Un file CSV è una semplice tabella, con una riga per ogni attività e le colonne per data, tipo, durata, chilometri, spese e note. Si apre con Excel, Numbers o Fogli Google ed è utile per fare calcoli propri, filtrare o conservare una copia dei dati. Non ha un'impaginazione: per un documento da consegnare usa il PDF.
---
### 6. Impostazioni (Zona Sicurezza)
Dalla scheda **Impostazioni** del menu puoi gestire profilo e dati:
- **Cambia Nome**: Modifica il tuo nome e cognome curatore (che compare nelle intestazioni dei PDF).
- **Elimina Pupillo**: Rimuove un pupillo e tutte le sue attività associate. Trattandosi di un'azione critica, l'applicazione ti chiederà di **confermare la scelta due volte di seguito**.
- **Elimina Profilo**: Cancella definitivamente il tuo account e tutti i dati registrati. Per evitare cancellazioni accidentali, l'applicazione ti costringerà a **digitare manualmente la parola "ELIMINA"** prima di procedere.
