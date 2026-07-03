-- =========================================================================
-- SCRIPT CREAZIONE STORED PROCEDURE - ERP PAYROLL SYSTEM
-- =========================================================================

-- 1. SP: Costo del Lavoro per CCNL
CREATE PROCEDURE SP_Analisi_Costo_Lavoro
AS
BEGIN
    SELECT
        c.TipoCCNL AS [Tipologia di CCNL],
        COUNT(DISTINCT c.ID_Dipendente) AS [Numero Dipendenti],
        FORMAT(AVG(ced.LordoInBusta), 'C', 'it-IT') AS [Media Lordo in Busta],
        FORMAT(SUM(ced.LordoInBusta), 'C', 'it-IT') AS [Totale Lordo Mese],
        FORMAT(MAX(ced.LordoInBusta), 'C', 'it-IT') AS [Massimo Lordo Mese],
        FORMAT(MIN(ced.LordoInBusta), 'C', 'it-IT') AS [Minimo Lordo Mese],
        FORMAT(AVG(ced.NettoDaPagare), 'C', 'it-IT') AS [Media Netto da Pagare],
        FORMAT(SUM(ced.NettoDaPagare), 'C', 'it-IT') AS [Totale Netto Mese],
        FORMAT(MAX(ced.NettoDaPagare), 'C', 'it-IT') AS [Massimo Netto Mese],
        FORMAT(MIN(ced.NettoDaPagare), 'C', 'it-IT') AS [Minimo Netto Mese],
        CONCAT(CAST(ROUND((SUM(ced.LordoInBusta) - SUM(ced.NettoDaPagare)) / SUM(ced.LordoInBusta) * 100, 2) AS DECIMAL(5,2)), ' %') AS [Percentuale Cuneo Fiscale]
    FROM Contratti c
        JOIN Cedolini ced ON c.ID_Contratto = ced.ID_Contratto
    GROUP BY c.TipoCCNL;
END;
GO

-- 2. SP: Elenco Dettagliato Dipendenti Attivi
CREATE PROCEDURE SP_Elenco_Dipendenti_Attivi
AS
BEGIN
    SELECT
        (d.Nome + ' ' + d.Cognome) AS [Nome Completo],
        c.TipoCCNL AS [Tipologia di CCNL],
        c.InquadramentoLivello AS [Livello]
    FROM Dipendenti d
        JOIN Contratti c ON d.ID_Dipendente = c.ID_Dipendente
    WHERE c.DataCessazione IS NULL;
END;
GO

-- 3. SP: Mappatura Demografica Aziendale
CREATE PROCEDURE SP_Mappatura_Demografica
AS
BEGIN
    SELECT
        c.TipoCCNL AS [Tipologia di CCNL],
        c.InquadramentoLivello AS [Livello],
        COUNT(d.ID_Dipendente) AS [Totale Risorse],
        ROUND(AVG(DATEDIFF(YEAR, d.DataNascita, GETDATE())), 1) AS [Eta Media],
        SUM(CASE WHEN c.PercentualePartTime < 100.00 THEN 1 ELSE 0 END) AS [Numero Part-Time]
    FROM Dipendenti d
        JOIN Contratti c ON d.ID_Dipendente = c.ID_Dipendente
    WHERE c.DataCessazione IS NULL
    GROUP BY c.TipoCCNL, c.InquadramentoLivello;
END;
GO

-- 4. SP: Passività Aziendali (Ferie e TFR)
-- Aggiunto parametro @MeseCompetenza
CREATE PROCEDURE SP_Analisi_Passivita_Aziendali
    @MeseCompetenza DATE = '2026-05-01'
AS
BEGIN
    SELECT
        c.TipoCCNL AS [Tipologia di CCNL],
        COUNT(DISTINCT d.ID_Dipendente) AS [Dipendenti Coinvolti],
        SUM(r.FerieResidueTotali) AS [Monte Ferie Residue],
        FORMAT(SUM(r.TFR_MaturatoAnno), 'C', 'it-IT') AS [Totale Accantonamento TFR]
    FROM Dipendenti d
        JOIN Contratti c ON d.ID_Dipendente = c.ID_Dipendente
        JOIN Cedolini ced ON c.ID_Contratto = ced.ID_Contratto
        JOIN Registri_Maturazione_Ferie r ON ced.ID_Cedolino = r.ID_Cedolino
    WHERE c.DataCessazione IS NULL
        AND ced.MeseCompetenza = @MeseCompetenza
    GROUP BY c.TipoCCNL;
END;
GO

-- 5. SP: Tasso Smaltimento Ferie
CREATE PROCEDURE SP_Tasso_Smaltimento_Ferie
AS
BEGIN
    SELECT
        c.TipoCCNL AS [Tipologia di CCNL],
        SUM(rmf.FerieMaturateMese) AS [Totale Ferie Maturate],
        SUM(rmf.FerieGoduteMese) AS [Totale Ferie Godute],
        CONCAT(CAST(ISNULL((SUM(rmf.FerieGoduteMese) / NULLIF(SUM(rmf.FerieMaturateMese), 0)) * 100, 0) AS DECIMAL(5,2)), ' %') AS [Tasso Smaltimento Mensile],
        SUM(rmf.FerieResidueTotali) AS [Debito Ferie Residue]
    FROM Contratti c
        JOIN Cedolini ced ON c.ID_Contratto = ced.ID_Contratto
        JOIN Registri_Maturazione_Ferie rmf ON ced.ID_Cedolino = rmf.ID_Cedolino
    GROUP BY c.TipoCCNL;
END;
GO

-- 6. SP: Assenteismo vs Straordinari
CREATE PROCEDURE SP_Assenteismo_Vs_Straordinari
    @MeseCompetenza DATE = '2026-05-01'
AS
BEGIN
    SELECT
        c.InquadramentoLivello AS [Livello],
        COUNT(DISTINCT c.ID_Dipendente) AS [Dipendenti Coinvolti],
        SUM(CASE WHEN dc.CodiceVoce IN ('8002', '8003', '8004') THEN dc.QuantitaOreGiorni ELSE 0.00 END) AS [Ore Straordinario Totali],
        SUM(CASE WHEN dc.CodiceVoce IN ('9001', '9002', '8602') THEN dc.QuantitaOreGiorni ELSE 0.00 END) AS [Ore/Giorni Assenza],
        FORMAT(SUM(CASE WHEN dc.CodiceVoce IN ('8002', '8003', '8004') THEN dc.ImportoProgressivo ELSE 0.00 END), 'C', 'it-IT') AS [Costo Straordinari]
    FROM Contratti c
        JOIN Cedolini ced ON c.ID_Contratto = ced.ID_Contratto
        JOIN Dettaglio_Cedolino dc ON ced.ID_Cedolino = dc.ID_Cedolino
        JOIN Config_Voci_Spesa cvs ON dc.CodiceVoce = cvs.CodiceVoce
    WHERE ced.MeseCompetenza = @MeseCompetenza
    GROUP BY c.InquadramentoLivello;
END;
GO

-- 7. SP: Analisi dei Superminimi
CREATE PROCEDURE SP_Analisi_Superminimi
AS
BEGIN
    SELECT
        c.InquadramentoLivello AS [Livello],
        COUNT(c.ID_Dipendente) AS [Totale Dipendenti],
        SUM(CASE WHEN vrb.SuperminimoAssorbibile > 0 THEN 1 ELSE 0 END) AS [Beneficiari Superminimo],
        FORMAT(AVG(CASE WHEN vrb.SuperminimoAssorbibile > 0 THEN vrb.SuperminimoAssorbibile ELSE NULL END), 'C', 'it-IT') AS [Superminimo Medio (sui beneficiari)],
        FORMAT(SUM(vrb.SuperminimoAssorbibile), 'C', 'it-IT') AS [Costo Mensile Superminimi]
    FROM Contratti c
        JOIN Voci_Retributive_Base vrb ON c.ID_Contratto = vrb.ID_Contratto
    WHERE c.DataCessazione IS NULL
    GROUP BY c.InquadramentoLivello;
END;
GO

-- 8. SP: Forchetta Retributiva
CREATE PROCEDURE SP_Forchetta_Retributiva
AS
BEGIN
    SELECT
        c.TipoCCNL AS [Tipologia di CCNL],
        COUNT(c.ID_Contratto) AS [Contratti Attivi],
        FORMAT(MIN(vrb.PagaBaseOrariaMensilizzata), 'C', 'it-IT') AS [Stipendio Base Minimo],
        FORMAT(MAX(vrb.PagaBaseOrariaMensilizzata), 'C', 'it-IT') AS [Stipendio Base Massimo],
        FORMAT(AVG(vrb.PagaBaseOrariaMensilizzata), 'C', 'it-IT') AS [Stipendio Base Medio],
        FORMAT(MAX(vrb.PagaBaseOrariaMensilizzata) - MIN(vrb.PagaBaseOrariaMensilizzata), 'C', 'it-IT') AS [Forchetta Retributiva (Gap)]
    FROM Contratti c
        JOIN Voci_Retributive_Base vrb ON c.ID_Contratto = vrb.ID_Contratto
    WHERE c.DataCessazione IS NULL
    GROUP BY c.TipoCCNL;
END;
GO

-- 9. SP: Busta Paga / Libro Unico del Lavoro (LUL)
-- Aggiunto parametro @IDCedolino per estrarre la singola busta paga
CREATE PROCEDURE SP_BustaPaga_LibroUnico
    @IDCedolino INT = NULL
AS
BEGIN
    SELECT
        ced.NumeroFoglio AS [Numero Cedolino],
        ced.MeseCompetenza AS [Mese Competenza],
        (d.Cognome + ' ' + d.Nome) AS [Dipendente],
        d.CodiceFiscale AS [Codice Fiscale],
        d.IBAN,
        c.TipoCCNL AS [CCNL Applicato],
        c.InquadramentoLivello AS [Livello],
        c.PercentualePartTime AS [% Part-Time],
        vrb.PagaBaseOrariaMensilizzata AS [Paga Base Mensile],
        vrb.IndennitaContingenza AS [Contingenza],
        vrb.SuperminimoAssorbibile AS [Superminimo],
        cvs.CodiceVoce AS [Codice Voce],
        cvs.DescrizioneVoce AS [Descrizione Voce],
        dc.QuantitaOreGiorni AS [Quantita (Ore/Giorni)],
        dc.TariffaBase AS [Tariffa Unitaria],
        CASE WHEN cvs.TipoVoce IN ('COMPETENZA', 'ASSEGNO_ESENTASSE') THEN dc.ImportoProgressivo ELSE 0.00 END AS [Importo Competenza],
        CASE WHEN cvs.TipoVoce IN ('TRATTENUTA_FISCALE', 'TRATTENUTA_CONTRIBUTO', 'DETRAZIONE') THEN dc.ImportoProgressivo ELSE 0.00 END AS [Importo Trattenuta],
        ced.LordoInBusta AS [Totale Lordo],
        ced.NettoDaPagare AS [Netto in Busta],
        rmf.FerieMaturateMese AS [Ferie Maturate Mese],
        rmf.FerieResidueTotali AS [Ferie Residue Totali],
        rmf.TFR_MaturatoAnno AS [TFR Accantonato Anno]
    FROM Cedolini ced
        JOIN Contratti c ON ced.ID_Contratto = c.ID_Contratto
        JOIN Dipendenti d ON c.ID_Dipendente = d.ID_Dipendente
        JOIN Voci_Retributive_Base vrb ON c.ID_Contratto = vrb.ID_Contratto
        JOIN Dettaglio_Cedolino dc ON ced.ID_Cedolino = dc.ID_Cedolino
        JOIN Config_Voci_Spesa cvs ON dc.CodiceVoce = cvs.CodiceVoce
        JOIN Registri_Maturazione_Ferie rmf ON ced.ID_Cedolino = rmf.ID_Cedolino
    WHERE (@IDCedolino IS NULL OR ced.ID_Cedolino = @IDCedolino);
END;
GO

-- 10. SP: Analisi FTE (Full-Time Equivalent)
CREATE PROCEDURE SP_Analisi_FTE
AS
BEGIN
    SELECT
        FORMAT(ced.MeseCompetenza, 'yyyy-MM') AS [Mese Competenza],
        COUNT(DISTINCT c.ID_Dipendente) AS [Headcount Fisico],
        SUM(c.PercentualePartTime / 100.0) AS [FTE (Forza Lavoro Effettiva)]
    FROM Cedolini ced
        JOIN Contratti c ON ced.ID_Contratto = c.ID_Contratto
    GROUP BY FORMAT(ced.MeseCompetenza, 'yyyy-MM');
END;
GO

-- 11. SP: Oneri Sociali e Costo Aziendale Consolidato
CREATE PROCEDURE SP_Oneri_Sociali_Costo_Aziendale
AS
BEGIN
    SELECT
        ced.ID_Cedolino,
        FORMAT(ced.MeseCompetenza, 'yyyy-MM') AS [Mese Competenza],
        (d.Cognome + ' ' + d.Nome) AS [Dipendente],
        c.TipoCCNL AS [CCNL],
        ced.LordoInBusta AS [Lordo Dipendente],
        ROUND(ced.LordoInBusta * 0.30, 2) AS [Oneri Sociali INPS Azienda],
        ROUND(ced.LordoInBusta / 13.5, 2) AS [Accantonamento TFR Mese],
        ROUND(ced.LordoInBusta + (ced.LordoInBusta * 0.30) + (ced.LordoInBusta / 13.5), 2) AS [Costo Aziendale Totale]
    FROM Cedolini ced
        JOIN Contratti c ON ced.ID_Contratto = c.ID_Contratto
        JOIN Dipendenti d ON c.ID_Dipendente = d.ID_Dipendente;
END;
GO

-- 12. SP: Incidenza Percentuale del Cuneo Fiscale
CREATE PROCEDURE SP_Incidenza_Cuneo_Fiscale
AS
BEGIN
    SET NOCOUNT ON;

    SELECT
        ced.ID_Cedolino,
        FORMAT(ced.MeseCompetenza, 'yyyy-MM') AS [Mese Competenza],
        (d.Cognome + ' ' + d.Nome) AS [Dipendente],
        c.TipoCCNL AS [CCNL],
        ced.LordoInBusta AS [Lordo Aziendale],
        
        -- Somma diretta delle colonne native della tabella Cedolini
        (ced.ContributiLavoratore + ced.TrattenutaIRPEF) AS [Trattenute Totali (Stato/INPS)],
        
        -- Calcolo percentuale basato sulle colonne native della testata
        ROUND(((ced.ContributiLavoratore + ced.TrattenutaIRPEF) / NULLIF(ced.LordoInBusta, 0)) * 100, 2) AS [% Incidenza Cuneo su Lordo],
        
        ced.NettoDaPagare AS [Netto in Tasca]
    FROM Cedolini ced
        JOIN Contratti c ON ced.ID_Contratto = c.ID_Contratto
        JOIN Dipendenti d ON c.ID_Dipendente = d.ID_Dipendente;
END;
GO

-- 13. SP: Calcolo Età Attuale Dipendenti
CREATE PROCEDURE SP_Eta_Dipendenti
AS
BEGIN
    SELECT
        ID_Dipendente,
        Nome,
        Cognome,
        DATEDIFF(YEAR, DataNascita, GETDATE()) - 
        CASE WHEN DATEADD(YEAR, DATEDIFF(YEAR, DataNascita, GETDATE()), DataNascita) > GETDATE() THEN 1 ELSE 0 END AS [Eta Attuale]
    FROM Dipendenti;
END;
GO

-- 14. SP: Previsione Liquidazione (Accruals)
CREATE PROCEDURE SP_Previsione_Liquidazione_Accruals
AS
BEGIN
    SELECT
        ced.ID_Cedolino,
        FORMAT(ced.MeseCompetenza, 'yyyy-MM') AS [Mese Competenza],
        (d.Cognome + ' ' + d.Nome) AS [Dipendente],
        c.TipoCCNL AS [CCNL],
        c.InquadramentoLivello AS [Livello],
        rmf.TFR_MaturatoAnno AS [Fondo TFR Accantonato],
        rmf.FerieResidueTotali AS [Ferie Residue (Ore)],
        ROUND((vrb.PagaBaseOrariaMensilizzata / 168.0), 2) AS [Costo Orario Stimato],
        ROUND(rmf.FerieResidueTotali * (vrb.PagaBaseOrariaMensilizzata / 168.0), 2) AS [Debito Ferie Monetizzato],
        ROUND(rmf.TFR_MaturatoAnno + (rmf.FerieResidueTotali * (vrb.PagaBaseOrariaMensilizzata / 168.0)), 2) AS [Esposizione Finanziaria Totale]
    FROM Contratti c
        JOIN Dipendenti d ON c.ID_Dipendente = d.ID_Dipendente
        JOIN Voci_Retributive_Base vrb ON c.ID_Contratto = vrb.ID_Contratto
        JOIN Cedolini ced ON c.ID_Contratto = ced.ID_Contratto
        JOIN Registri_Maturazione_Ferie rmf ON ced.ID_Cedolino = rmf.ID_Cedolino
    WHERE c.DataCessazione IS NULL;
END;
GO

-- 15. SP: Analisi ESG e Diversity (Gender Pay Gap)
CREATE PROCEDURE SP_ESG_Gender_Pay_Gap
AS
BEGIN
    SELECT
        c.TipoCCNL AS [CCNL],
        c.InquadramentoLivello AS [Livello],
        SUM(CASE WHEN CAST(SUBSTRING(d.CodiceFiscale, 10, 2) AS INT) < 40 THEN 1 ELSE 0 END) AS [Organico Uomini],
        SUM(CASE WHEN CAST(SUBSTRING(d.CodiceFiscale, 10, 2) AS INT) > 40 THEN 1 ELSE 0 END) AS [Organico Donne],
        FORMAT(AVG(CASE WHEN CAST(SUBSTRING(d.CodiceFiscale, 10, 2) AS INT) < 40 THEN vrb.PagaBaseOrariaMensilizzata ELSE NULL END), 'C', 'it-IT') AS [Media Base Uomini],
        FORMAT(AVG(CASE WHEN CAST(SUBSTRING(d.CodiceFiscale, 10, 2) AS INT) > 40 THEN vrb.PagaBaseOrariaMensilizzata ELSE NULL END), 'C', 'it-IT') AS [Media Base Donne],
        CONCAT(CAST(ISNULL(((AVG(CASE WHEN CAST(SUBSTRING(d.CodiceFiscale, 10, 2) AS INT) < 40 THEN vrb.PagaBaseOrariaMensilizzata ELSE NULL END) - AVG(CASE WHEN CAST(SUBSTRING(d.CodiceFiscale, 10, 2) AS INT) > 40 THEN vrb.PagaBaseOrariaMensilizzata ELSE NULL END)) / NULLIF(AVG(CASE WHEN CAST(SUBSTRING(d.CodiceFiscale, 10, 2) AS INT) < 40 THEN vrb.PagaBaseOrariaMensilizzata ELSE NULL END), 0)) * 100, 0) AS DECIMAL(5,2)), ' %') AS [Gender Pay Gap (%)],
        FORMAT(AVG(CASE WHEN CAST(SUBSTRING(d.CodiceFiscale, 10, 2) AS INT) < 40 AND vrb.SuperminimoAssorbibile > 0 THEN vrb.SuperminimoAssorbibile ELSE NULL END), 'C', 'it-IT') AS [Media Superminimo Uomini],
        FORMAT(AVG(CASE WHEN CAST(SUBSTRING(d.CodiceFiscale, 10, 2) AS INT) > 40 AND vrb.SuperminimoAssorbibile > 0 THEN vrb.SuperminimoAssorbibile ELSE NULL END), 'C', 'it-IT') AS [Media Superminimo Donne]
    FROM Contratti c
        JOIN Dipendenti d ON c.ID_Dipendente = d.ID_Dipendente
        JOIN Voci_Retributive_Base vrb ON c.ID_Contratto = vrb.ID_Contratto
    WHERE c.DataCessazione IS NULL
    GROUP BY c.TipoCCNL, c.InquadramentoLivello;
END;
GO

