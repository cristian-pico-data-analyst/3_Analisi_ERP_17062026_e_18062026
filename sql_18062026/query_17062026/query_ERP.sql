-- Inizializzo il server e lo preparo per essere utilizzato
USE ERP_Payroll_System;

-- Prima di iniziare l'analisi e la manipolazione dei dati, visualizzo tutti i record presenti all'interno delle colonne relative al database ERP_Payroll_System
SELECT * FROM Cedolini;
SELECT * FROM Config_Voci_Spesa;
SELECT * FROM Contratti;
SELECT * FROM Dettaglio_Cedolino;
SELECT * FROM Dipendenti;
SELECT * FROM Registri_Maturazione_Ferie;
SELECT * FROM Voci_Retributive_Base;

/* ANALISI DEL COSTO DEL LAVORO PER CCNL  
  Aggregazione per tipologia contrattuale per ottenere:  
  - Organico (totale dipendenti)  
  - Monte stipendi mensile (Lordo e Netto)  
  - Incidenza % media del cuneo fiscale
*/
SELECT 
    c.TipoCCNL AS [Tipologia di CCNL],
    COUNT(DISTINCT c.ID_Dipendente) AS [Numero Dipendenti],

    -- Analisi relativo ai Lordi
    FORMAT(AVG(ced.LordoInBusta), 'C', 'it-IT') AS [Media Lordo in Busta],
    FORMAT(SUM(ced.LordoInBusta), 'C', 'it-IT') AS [Totale Lordo Mese],
    FORMAT(MAX(ced.LordoInBusta), 'C', 'it-IT') AS [Massimo Lordo Mese],
    FORMAT(MIN(ced.LordoInBusta), 'C', 'it-IT') AS [Minimo Lordo Mese],

    -- Analisi relativo ai Netti
    FORMAT(AVG(ced.NettoDaPagare), 'C', 'it-IT') AS [Media Netto da Pagare],
    FORMAT(SUM(ced.NettoDaPagare), 'C', 'it-IT') AS [Totale Netto Mese],
    FORMAT(MAX(ced.NettoDaPagare), 'C', 'it-IT') AS [Massimo Netto Mese],
    FORMAT(MIN(ced.NettoDaPagare), 'C', 'it-IT') AS [Minimo Netto Mese],

    CONCAT(CAST(ROUND((SUM(ced.LordoInBusta) - SUM(ced.NettoDaPagare)) / SUM(ced.LordoInBusta) * 100, 2) AS DECIMAL(5,2)), ' %') AS [Percentuale Cuneo Fiscale]
FROM Contratti c
JOIN Cedolini ced ON c.ID_Contratto = ced.ID_Contratto
GROUP BY c.TipoCCNL
ORDER BY SUM(ced.LordoInBusta) DESC;

/* ELENCO DETTAGLIATO DIPENDENTI ATTIVI   
   Estrazione dell'anagrafica di base unita ai dati contrattuali.   
   Filtra solo il personale attualmente in forza (DataCessazione NULL)    
   e ordina i risultati per tipo di contratto, livello gerarchico e ordine alfabetico.
*/
SELECT    
   (d.Nome + ' ' + d.Cognome) AS [Nome Completo],
   c.TipoCCNL AS [Tipologia di CCNL],
   c.InquadramentoLivello AS [Livello]
FROM Dipendenti d
JOIN Contratti c ON d.ID_Dipendente = c.ID_Dipendente
WHERE c.DataCessazione IS NULL
ORDER BY c.TipoCCNL, c.InquadramentoLivello, [Nome Completo];

/* MAPPATURA DEMOGRAFICA AZIENDALE   
   Aggregazione del personale attivo ripartito per CCNL e Livello.   
   Per ogni cluster vengono calcolati:   
   - Totale organico (Headcount)   
   - Età media delle risorse   
   - Incidenza dei contratti part-time
*/
SELECT 
   c.TipoCCNL AS [Tipologia di CCNL],
   c.InquadramentoLivello AS [Livello],
   COUNT(d.ID_Dipendente) AS [Totale Risorse],
   ROUND(AVG(DATEDIFF(YEAR, d.DataNascita, GETDATE())), 1) AS [Eta Media],
   SUM(CASE WHEN c.PercentualePartTime < 100.00 THEN 1 ELSE 0 END) AS [Numero Part-Time]
FROM Dipendenti d
JOIN Contratti c ON d.ID_Dipendente = c.ID_Dipendente
WHERE c.DataCessazione IS NULL -- Solo dipendenti attivi
GROUP BY c.TipoCCNL, c.InquadramentoLivello
ORDER BY c.TipoCCNL, c.InquadramentoLivello;

/* ANALISI DELLE PASSIVITA' AZIENDALI (FERIE E TFR)   
   Valutazione del debito accumulato dall'azienda verso i dipendenti attivi.   
   Raggruppa per CCNL e calcola:   
   - Il monte ore/giorni totale di ferie ancora da godere   
   - L'accantonamento totale del TFR per l'anno in corso
*/
SELECT 
    c.TipoCCNL AS [Tipologia di CCNL],
    COUNT(DISTINCT d.ID_Dipendente) AS [Dipendenti Coinvolti],
    
    -- Somma pura per avere il dato numerico (utile per i grafici)
    SUM(r.FerieResidueTotali) AS [Monte Ferie Residue],
    
    -- TFR formattato in valuta per la lettura a terminale
    FORMAT(SUM(r.TFR_MaturatoAnno), 'C', 'it-IT') AS [Totale Accantonamento TFR]
FROM Dipendenti d
JOIN Contratti c ON d.ID_Dipendente = c.ID_Dipendente
JOIN Cedolini ced ON c.ID_Contratto = ced.ID_Contratto
JOIN Registri_Maturazione_Ferie r ON ced.ID_Cedolino = r.ID_Cedolino
WHERE c.DataCessazione IS NULL -- Consideriamo solo chi è attualmente in forza
  AND ced.MeseCompetenza = '2026-05-01' -- Focalizziamo l'analisi sull'ultimo mese chiuso
GROUP BY c.TipoCCNL
-- Ordiniamo dal contratto che pesa di più in termini di ferie arretrate
ORDER BY SUM(r.FerieResidueTotali) DESC;

/* ANALISI TASSO DI SMALTIMENTO FERIE   
   Confronto tra le ferie maturate e quelle effettivamente godute nel mese.   
   Un tasso inferiore al 100% indica che i dipendenti stanno accumulando ferie,   
   mentre un tasso superiore al 100% indica che stanno smaltendo gli arretrati.
*/
SELECT 
    c.TipoCCNL AS [Tipologia di CCNL],
    SUM(rmf.FerieMaturateMese) AS [Totale Ferie Maturate],
    SUM(rmf.FerieGoduteMese) AS [Totale Ferie Godute],
    
    -- Calcolo del tasso in % gestendo l'eventuale divisione per zero
    CONCAT(
        CAST(
            ISNULL((SUM(rmf.FerieGoduteMese) / NULLIF(SUM(rmf.FerieMaturateMese), 0)) * 100, 0) 
        AS DECIMAL(5,2)), 
    ' %') AS [Tasso Smaltimento Mensile],
    
    SUM(rmf.FerieResidueTotali) AS [Debito Ferie Residue]
FROM Contratti c
JOIN Cedolini ced ON c.ID_Contratto = ced.ID_Contratto
JOIN Registri_Maturazione_Ferie rmf ON ced.ID_Cedolino = rmf.ID_Cedolino
GROUP BY c.TipoCCNL
ORDER BY [Debito Ferie Residue] DESC;

 /* ANALISI ASSENTEISMO VS STRAORDINARI   
   Confronto tra le ore di lavoro extra (Straordinari) e le assenze (Malattia/Permessi).   
   Evidenzia i colli di bottiglia operativi, lo stress del personale e il relativo   
   impatto economico per l'azienda, raggruppato per Livello di inquadramento.
*/
SELECT 
    c.InquadramentoLivello AS [Livello],
    COUNT(DISTINCT c.ID_Dipendente) AS [Dipendenti Coinvolti],
    
    -- Calcolo delle ore di lavoro extra (Codici 8002, 8003,

/* REPORT DI PREVISIONE LIQUIDAZIONE E ACCRUALS (DEBITO LATENTE)
   
   Obiettivo: Calcolare il debito latente dell'azienda verso i dipendenti.
   Trasforma il monte ferie (espresso in ore) in un valore economico (Euro) 
   e vi somma il fondo TFR accantonato, mostrando l'esposizione finanziaria totale 
   (Accruals) da tenere in bilancio.
*/
SELECT 
    (d.Cognome + ' ' + d.Nome) AS [Dipendente],
    c.TipoCCNL AS [CCNL],
    c.InquadramentoLivello AS [Livello],
    
    -- 1. Il Fondo TFR (già un valore economico)
    rmf.TFR_MaturatoAnno AS [Fondo TFR Accantonato (€)],
    
    -- 2. Monetizzazione delle Ferie
    rmf.FerieResidueTotali AS [Ferie Residue (Ore)],
    ROUND((vrb.PagaBaseOrariaMensilizzata / 168.0), 2) AS [Costo Orario Stimato (€)],
    
    -- Moltiplichiamo le ore residue per il costo orario
    ROUND(rmf.FerieResidueTotali * (vrb.PagaBaseOrariaMensilizzata / 168.0), 2) AS [Debito Ferie Monetizzato (€)],
    
    -- 3. KPI FINALE: Debito Totale Latente (TFR + Ferie da liquidare)
    ROUND(
        rmf.TFR_MaturatoAnno + (rmf.FerieResidueTotali * (vrb.PagaBaseOrariaMensilizzata / 168.0)), 2
    ) AS [Esposizione Finanziaria Totale (€)]
    
FROM Contratti c
JOIN Dipendenti d ON c.ID_Dipendente = d.ID_Dipendente
JOIN Voci_Retributive_Base vrb ON c.ID_Contratto = vrb.ID_Contratto
JOIN Cedolini ced ON c.ID_Contratto = ced.ID_Contratto
JOIN Registri_Maturazione_Ferie rmf ON ced.ID_Cedolino = rmf.ID_Cedolino

-- Filtriamo per il personale attivo e per l'ultimo mese consolidato
WHERE c.DataCessazione IS NULL 
  AND ced.MeseCompetenza = '2026-05-01'

-- Ordiniamo partendo dal dipendente che, in caso di uscita, costerebbe di più all'azienda in liquidazione
ORDER BY [Esposizione Finanziaria Totale (€)] DESC;