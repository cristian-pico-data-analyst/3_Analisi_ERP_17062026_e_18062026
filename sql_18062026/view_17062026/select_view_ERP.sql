/* =========================================================================
   RECAP ANALISI HR & PAYROLL - ESECUZIONE QUERY
   ========================================================================= */

-- 1. Costo del Lavoro per CCNL
SELECT * FROM VW_Analisi_Costo_Lavoro ORDER BY [Totale Lordo Mese] DESC;

-- 2. Elenco Dipendenti Attivi
SELECT * FROM VW_Elenco_Dipendenti_Attivi ORDER BY [Tipologia di CCNL], [Livello];

-- 3. Mappatura Demografica
SELECT * FROM VW_Mappatura_Demografica ORDER BY [Tipologia di CCNL], [Livello];

-- 4. Passività Aziendali (Ferie e TFR)
SELECT * FROM VW_Analisi_Passivita_Aziendali ORDER BY [Monte Ferie Residue] DESC;

-- 5. Tasso Smaltimento Ferie
SELECT * FROM VW_Tasso_Smaltimento_Ferie ORDER BY [Debito Ferie Residue] DESC;

-- 6. Assenteismo vs Straordinari
SELECT * FROM VW_Assenteismo_Vs_Straordinari ORDER BY [Ore Straordinario Totali] DESC;

-- 7. Analisi dei Superminimi
SELECT * FROM VW_Analisi_Superminimi ORDER BY [Costo Mensile Superminimi] DESC;

-- 8. Forchetta Retributiva
SELECT * FROM VW_Forchetta_Retributiva ORDER BY [Forchetta Retributiva (Gap)] DESC;

-- 9. Operativa: Libro Unico (LUL) - Esempio su un ID Cedolino specifico
SELECT * FROM VW_BustaPaga_LibroUnico WHERE [Numero Cedolino] = '1001';

-- 10. Analisi FTE (Full-Time Equivalent)
SELECT * FROM VW_10_Analisi_FTE ORDER BY [Mese Competenza] DESC;

-- 11. Oneri Sociali e Costo Aziendale
SELECT * FROM VW_11_Oneri_Sociali_Costo_Aziendale ORDER BY [Costo Aziendale Totale] DESC;

-- 12. Incidenza Cuneo Fiscale
SELECT * FROM VW_12_Incidenza_Cuneo_Fiscale ORDER BY [% Incidenza Cuneo su Lordo] DESC;

-- 13. Calcolo Età Attuale Dipendenti
SELECT * FROM VW_Eta_Dipendenti ORDER BY [Eta Attuale] DESC;

-- 14. Report Previsione Liquidazione (Accruals)
SELECT * FROM VW_13_Previsione_Liquidazione_Accruals ORDER BY [Esposizione Finanziaria Totale] DESC;

-- 15. Analisi ESG (Gender Pay Gap)
SELECT * FROM VW_ESG_Gender_Pay_Gap ORDER BY [CCNL], [Livello];