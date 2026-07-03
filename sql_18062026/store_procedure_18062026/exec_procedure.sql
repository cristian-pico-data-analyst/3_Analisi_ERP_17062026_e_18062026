-- =========================================================================
-- ESECUZIONE STORED PROCEDURE - ERP PAYROLL SYSTEM
-- =========================================================================

-- 1. Costo del Lavoro per CCNL
EXEC SP_Analisi_Costo_Lavoro;
GO

-- 2. Elenco Dettagliato Dipendenti Attivi
EXEC SP_Elenco_Dipendenti_Attivi;
GO

-- 3. Mappatura Demografica Aziendale
EXEC SP_Mappatura_Demografica;
GO

-- 4. Passività Aziendali (Ferie e TFR)
-- Esecuzione standard (Usa il default '2026-05-01')
EXEC SP_Analisi_Passivita_Aziendali;
-- Esecuzione con parametro (Test per un mese specifico)
EXEC SP_Analisi_Passivita_Aziendali @MeseCompetenza = '2026-06-01';
GO

-- 5. Tasso Smaltimento Ferie
EXEC SP_Tasso_Smaltimento_Ferie;
GO

-- 6. Assenteismo vs Straordinari
-- Esecuzione standard (Usa il default '2026-05-01')
EXEC SP_Assenteismo_Vs_Straordinari;
-- Esecuzione con parametro (Test per un mese specifico)
EXEC SP_Assenteismo_Vs_Straordinari @MeseCompetenza = '2026-04-01';
GO

-- 7. Analisi dei Superminimi
EXEC SP_Analisi_Superminimi;
GO

-- 8. Forchetta Retributiva
EXEC SP_Forchetta_Retributiva;
GO

-- 9. Busta Paga / Libro Unico del Lavoro (LUL)
-- Esecuzione standard (Estrae tutti i cedolini essendo NULL di default)
EXEC SP_BustaPaga_LibroUnico;
-- Esecuzione mirata (Estrae la singola busta paga con ID 5)
EXEC SP_BustaPaga_LibroUnico @IDCedolino = 5;
GO

-- 10. Analisi FTE (Full-Time Equivalent)
EXEC SP_Analisi_FTE;
GO

-- 11. Oneri Sociali e Costo Aziendale Consolidato
EXEC SP_Oneri_Sociali_Costo_Aziendale;
GO

-- 12. Incidenza Percentuale del Cuneo Fiscale
EXEC SP_Incidenza_Cuneo_Fiscale;
GO

-- 13. Calcolo Età Attuale Dipendenti
EXEC SP_Eta_Dipendenti;
GO

-- 14. Previsione Liquidazione (Accruals)
EXEC SP_Previsione_Liquidazione_Accruals;
GO

-- 15. Analisi ESG e Diversity (Gender Pay Gap)
EXEC SP_ESG_Gender_Pay_Gap;
GO