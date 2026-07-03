# 📊 Playbook Power BI: Progetto ERP_Payroll_System

## ⚙️ Regole Generali e Impostazioni Iniziali

* **Inserimento Campi (Best Practice):** All'interno della scheda *Visualizations -> Build visual* è presente una sezione dedicata dove poter inserire le righe (Rows), le colonne (Columns) e i valori (Values). Trascinare i valori interessati sempre e solo qui, senza lavorare o trascinare direttamente sulla tabella/canvas.
* **Cambiare la Valuta in Euro (€):** Non usare Power Query per questo. Seleziona il campo monetario nel pannello **Data** a destra. Nel menu in alto **Column tools**, vai nella sezione **Formatting**, clicca sulla freccina accanto al simbolo $ o £ e cerca l'opzione **€ Euro**.
* **Copiare la Formattazione (Format Painter):** Per avere tutte le Card uguali senza rifarle da zero, seleziona una Card già formattata, clicca sull'icona **Format painter** (il pennello giallo) nella scheda **Home** in alto, e poi clicca sulla nuova Card da formattare.
* **Centrare i Testi nelle Card:** Seleziona la Card -> **Format visual** (icona pennello) -> **General** -> **Title** -> *Alignment* (Centro). Per il numero grande, vai su **Visual** -> **Callout value** -> *Horizontal alignment* (Centro).
* **Mostrare i Numeri per Esteso (Rimuovere K o M):** Di default, Power BI abbrevia i numeri grandi. Per vedere gli importi esatti (fondamentale per documenti HR e paghe):
  * *Nei Grafici:* Seleziona il grafico -> **Format visual** -> **Data labels** -> espandi **Values** -> cambia **Display units** da *Auto* a **None**.
  * *Nelle Card:* Seleziona la Card -> **Format visual** -> **Visual** -> espandi **Callout value** -> cambia **Display units** su **None**.

---

## 🏠 Pagina 0: Home & Navigazione (Copertina)

**Obiettivo:** Accogliere l'utente, fornire il contesto del progetto e indirizzarlo verso le aree tematiche tramite un menu di navigazione intuitivo.

### 1. Elementi Visivi Principali

* **Sfondo (Canvas Background):** Tinta unita scura (es. Blu Corporate) per un look "App-like" ed elegante.
* **Titolo Progetto:** Text box in grande (es. "ERP Payroll System").
* **Sottotitolo/Descrizione:** Breve spiegazione (es. "Dashboard interattiva per l'analisi dei costi del lavoro, passività HR e metriche ESG").

### 2. Menu di Navigazione (Page Navigator)

* **Visual utilizzato:** Page Navigator (*Insert -> Buttons -> Navigator -> Page navigator*).
* **Funzionamento:** Genera automaticamente i bottoni per tutte le pagine visibili nel report.
* **Tip Visivo:** Vai su *Format navigator -> Shape* e imposta *Rounded Rectangle* (Rettangolo arrotondato). Nella sezione *Style*, imposta lo stato *Hover* (Al passaggio del mouse) con un colore di riempimento più chiaro per dare all'utente il feedback visivo che il bottone è cliccabile.

### 3. Metadati e Info di Sistema (Footer)

* **Text box:** Inserire in basso a destra le informazioni di base del report per certificare l'aggiornamento dei dati:
  * *Autore:* [Tuo Nome] - Data Analyst
  * *Data Source:* SQL Server Database (ERP_Payroll_System)
  * *Ultimo Aggiornamento:* [Mese/Anno]

## 📈 Pagina 1: Executive Overview

**Obiettivo:** Fornire alla Direzione una fotografia immediata dei costi aziendali e della struttura demografica.

### 1. KPI Cards (I totali in alto)

* **Visual utilizzato:** Card (Icona "123")
* **Card 1 (Headcount):** Inserisci `Numero Dipendenti` [Tabella: *VW_Analisi_Costo_Lavoro*] in **Fields**.
* **Card 2 (Costo Totale):** Inserisci `Totale Lordo Mese` [Tabella: *VW_Analisi_Costo_Lavoro*] in **Fields**.
* **Card 3 (Netto Medio):** Inserisci `Media Netto da Pagare` in **Fields** impostando l'aggregazione su **Average** (Media).

### 2. Costo del Lavoro per CCNL

* **Visual utilizzato:** Clustered bar chart (Barre orizzontali)
* **Y-axis:** `Tipologia di CCNL`
* **X-axis:** `Totale Lordo Mese`
* **Tip visivo:** Vai su **Format visual** -> **Data labels** -> **On** per mostrare le cifre esatte.

### 3. Distribuzione Gerarchica

* **Visual utilizzato:** Donut chart (Grafico a ciambella)
* **Legend:** `Livello` [Tabella: *VW_Mappatura_Demografica*]
* **Values:** `Totale Risorse`
* **Tip visivo:** Vai su **Format visual** -> Spegni la **Legend** (Off). Su **Detail labels** imposta *Label contents* su **Category, percent of total**.

---

## 👥 Pagina 2: HR & Passività

**Obiettivo:** Monitorare l'esposizione finanziaria aziendale (Ferie/TFR) e le policy di fidelizzazione (Superminimi).

### 1. KPI Cards (I contatori del debito in alto)

* **Card 1 (TFR):** `Totale Accantonamento TFR` [Tabella: *VW_Analisi_Passivita_Aziendali*].
* **Card 2 (Ferie):** `Monte Ferie Residue`.

### 2. Analisi Investimento sui Talenti (Matrice Superminimi)

* **Visual utilizzato:** Matrix
* **Rows:** `Livello` [Tabella: *VW_Analisi_Superminimi*]
* **Values:** `Beneficiari Superminimo` e `Costo Mensile Superminimi`.
* **Tip visivo:** Clicca col tasto destro su `Costo Mensile Superminimi` (in Values) -> **Conditional formatting** -> **Data bars**.

### 3. Debito Ferie per CCNL

* **Visual utilizzato:** Funnel (Grafico a imbuto)
* **Category:** `Tipologia di CCNL`
* **Values:** `Monte Ferie Residue`
* **Tip visivo:** Ottimo per mostrare l'ordinamento decrescente del debito. Assicurati che le **Data labels** siano On.

---

## 📄 Pagina 3: Generatore Cedolini (LUL)

**Obiettivo:** Estrarre e visualizzare la singola busta paga, replicando la struttura del Libro Unico del Lavoro.

### 1. Il Motore di Ricerca (Slicer)

* **Visual utilizzato:** Slicer
* **Field:** `Dipendente` o `Numero Cedolino`
* **Tip visivo:** Vai su **Format visual** -> **Slicer settings** -> *Style* su **Dropdown** (Menu a tendina).

### 2. Testata del Cedolino

* **Visual utilizzato:** Card (Allineate in alto)
* **Campi:** `Dipendente`, `Codice Fiscale`, `Paga Base Mensile`, `Netto in Busta`.
* **Tip visivo:** Spegni lo sfondo delle Card (*Effects* -> *Background* Off).

### 3. Corpo del Cedolino (La Matrice Fiscale)

* **Visual utilizzato:** Matrix
* **Rows:** `Codice Voce` e poi `Descrizione Voce`. *(Attenzione: inserirli dal pannello Build Visual, non dal canvas)*.
* **Values:** `Importo Competenza` e poi `Importo Trattenuta`.
* **Tip visivo (Piatto):** Vai su **Format visual** -> **Row headers** -> **Options** -> disattiva **Stepped layout**. Infine spegni i **Subtotals**.

### 4. Il Piede (Contatori)

* **Visual utilizzato:** Table
* **Columns:** `Ferie Maturate Mese`, `Ferie Residue Totali`, `TFR Accantonato Anno`.

### 5. Grafico di Sintesi Retributiva

* **Visual utilizzato:** Treemap (Grafico ad albero)
* **Values:** Trascina nel box i campi `Paga Base Mensile`, `Importo Competenza`, `Netto in Busta` e `Superminimo`.
* **Tip visivo:** Il grafico ad albero è ideale per mostrare il peso proporzionale delle singole voci. Vai su **Format visual** e assicurati di attivare le **Data labels** (impostando *Display units* su *None* per vedere gli importi esatti dentro i rettangoli).

---

## 💶 Pagina 4: Finance & Accruals

**Obiettivo:** Quantificare il Total Cost of Employment (TCE) e monitorare l'esposizione finanziaria dell'azienda (Accruals) per TFR e ferie non godute.

### 1. KPI Cards Finanziarie

* **Visual utilizzato:** Card (Icona "123")
* **Card 1 (Esposizione Totale):** Inserisci `Esposizione Finanziaria Totale` [Tabella: *VW_13_Previsione_Liquidazione_Accruals*].
* **Card 2 (Ferie Monetizzate):** Inserisci `Debito Ferie Monetizzato` [Tabella: *VW_13_Previsione_Liquidazione_Accruals*].

### 2. Scomposizione Costo Aziendale

* **Visual utilizzato:** Stacked column chart (Grafico a colonne in pila) o Stacked bar chart (Grafico a barre in pila)
* **Asse X (o Y in base all'orientamento):** `CCNL` o `Mese Competenza`
* **Asse Y (o X per i valori):** Inserire in sequenza `Lordo Dipendente`, `Oneri Sociali INPS Azienda`, `Accantonamento TFR Mese` [Tabella: *VW_11_Oneri_Sociali_Costo_Aziendale*].
* **Tip visivo:** Assegnare colori logici e coerenti (es. Blu scuro per Lordo, Arancione per INPS, Grigio per TFR) tramite il pannello *Format visual* -> *Columns/Bars* -> *Colors*.

### 3. Matrice Rischio Liquidazione (Accruals)

* **Visual utilizzato:** Matrix
* **Rows:** `CCNL` e livello inferiore `Dipendente` [Tabella: *VW_13_Previsione_Liquidazione_Accruals*].
* **Values:** `Fondo TFR Accantonato`, `Debito Ferie Monetizzato` ed `Esposizione Finanziaria Totale`.
* **Tip visivo:** Attivare le **Data bars** (Barre dei dati) sulla colonna `Esposizione Finanziaria Totale`.

### 4. Top 5 Dipendenti per Costo Reale

* **Visual utilizzato:** Clustered bar chart (Barre orizzontali)
* **Y-axis:** `Dipendente`
* **X-axis:** `Costo Aziendale Totale`
* **Impostazione Filtro:** Pannello *Filters* -> Filtro sul visual -> `Dipendente` -> Tipo: **Top N** (Primi N) -> Valore: **5** -> In base al valore: trascinare il campo `Costo Aziendale Totale` e cliccare su **Applica filtro**.

---

## 🌱 Pagina 5: Analisi ESG & Diversity

**Obiettivo:** Misurare l'equità retributiva interna e la distribuzione di genere in azienda a supporto del Bilancio di Sostenibilità.

### 1. KPI Cards (Composizione Organico)

* **Visual utilizzato:** Card (Icone "123" affiancate)
* **Card 1 (Uomini):** Inserisci `Organico Uomini` [Tabella: *VW_ESG_Gender_Pay_Gap*] impostando l'aggregazione su *Sum*.
* **Card 2 (Donne):** Inserisci `Organico Donne` [Tabella: *VW_ESG_Gender_Pay_Gap*] impostando l'aggregazione su *Sum*.
* **Tip visivo:** Assegnare due colori distinti (es. Verde Petrolio per gli uomini, Oro/Arancione per le donne) tramite il menu *Callout value* -> *Color*. Mantenere questi colori per tutta la pagina.

### 2. Gender Pay Gap (Divario Paga Base)

* **Visual utilizzato:** Clustered bar chart (Barre orizzontali raggruppate)
* **Y-axis:** `Livello`
* **X-axis (Valori):** `Media Base Uomini` e `Media Base Donne`.
* **Tip visivo:** Formattare i colori delle singole barre in modo che richiamino le KPI Cards.

### 3. Diversity Mix (Distribuzione per Livello/Reparto)

* **Visual utilizzato:** 100% Stacked bar chart (Grafico a barre in pila 100%)
* **Y-axis:** `CCNL` (oppure `Livello`)
* **X-axis (Valori):** `Organico Uomini` e `Organico Donne`.
* **Tip visivo:** Mostra la segregazione orizzontale o verticale in percentuale netta, mantenendo la stessa palette cromatica.

### 4. Matrice dell'Equità Premiale (Focus Superminimi)

* **Visual utilizzato:** Matrix
* **Rows:** `Livello`
* **Values:** `Media Superminimo Uomini` e `Media Superminimo Donne`.

---

## 📝 Box Testuali: Storytelling & Guida alla Lettura

**Pagina 1 (Overview Direzionale):**

> *Costo del Lavoro per CCNL:* Evidenzia l'assorbimento delle risorse finanziarie ripartito per tipologia contrattuale.
> *Distribuzione Gerarchica:* Mostra la composizione dell'organico aziendale e la concentrazione delle risorse.

**Pagina 2 (HR & Passività):**

> *Debito Ferie:* Mappa il volume delle ferie arretrate. La struttura a imbuto indica dove concentrare lo smaltimento.
> *Investimento Talenti:* Mostra la distribuzione dei "Superminimi", evidenziando dove si alloca il maggior budget.

**Pagina 3 (Generatore Cedolini):**

> *Ricerca Documento:* Utilizza il menu a tendina in alto per isolare il documento.
> *Corpo Paga:* La colonna "Competenza" espone gli elementi lordi a credito, la colonna "Trattenuta" dettaglia le ritenute fiscali e previdenziali.
> *Sintesi Retributiva:* La scomposizione ad albero offre un impatto visivo immediato sulle proporzioni dei principali elementi del cedolino.

**Pagina 4 (Finance & Accruals):**

> *Scomposizione Costo Aziendale:* Evidenzia il Total Cost of Employment (TCE). Stratifica il lordo aggiungendo INPS e TFR per mostrare il reale esborso complessivo mensile per l'azienda.
> *Top 5 e Accruals:* Isola i dipendenti con il maggior impatto economico consolidato. Mappa il debito latente verso i dipendenti combinando il fondo TFR e il valore monetizzato delle ferie non godute.

**Pagina 5 (Analisi ESG & Diversity):**

> *Diversity Mix:* Mappa la distribuzione demografica per identificare eventuali sbilanciamenti di genere nei diversi reparti aziendali o ai vertici manageriali.
> *Equità Retributiva (Pay Gap):* Confronta la retribuzione base e l'erogazione dei superminimi a parità di inquadramento. L'obiettivo è isolare le disparità per garantire politiche salariali trasparenti.
