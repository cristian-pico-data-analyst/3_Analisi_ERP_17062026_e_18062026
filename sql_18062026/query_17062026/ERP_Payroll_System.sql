-- =========================================================================
-- ARCHITETTURA DI LIVELLO ALTO: SISTEMA PAGHE
-- =========================================================================
CREATE DATABASE ERP_Payroll_System;
GO

USE ERP_Payroll_System;
GO

-- 1. ANAGRAFICA COMPLETA DIPENDENTI
CREATE TABLE Dipendenti (
    ID_Dipendente INT IDENTITY(1,1) PRIMARY KEY,
    Cognome NVARCHAR(50) NOT NULL,
    Nome NVARCHAR(50) NOT NULL,
    CodiceFiscale CHAR(16) UNIQUE NOT NULL,
    DataNascita DATE NOT NULL,
    ComuneResidenza NVARCHAR(50) NOT NULL,
    IBAN CHAR(27) NOT NULL
);

-- 2. DIZIONARIO DELLE VOCI DI BUSTA PAGA (Logica di Core Banking / Paghe)
CREATE TABLE Config_Voci_Spesa (
    CodiceVoce VARCHAR(10) PRIMARY KEY,
    DescrizioneVoce NVARCHAR(100) NOT NULL,
    TipoVoce VARCHAR(50) NOT NULL CHECK (TipoVoce IN ('COMPETENZA', 'TRATTENUTA_CONTRIBUTO', 'TRATTENUTA_FISCALE', 'DETRAZIONE', 'ASSEGNO_ESENTASSE')),
    IsImponibileIRPEF BIT NOT NULL DEFAULT 1,
    IsImponibileContributivo BIT NOT NULL DEFAULT 1
);

-- 3. CONTRATTI DI LAVORO (Supporta contratti sovrapposti, multipli e storici)
CREATE TABLE Contratti (
    ID_Contratto INT IDENTITY(1,1) PRIMARY KEY,
    ID_Dipendente INT NOT NULL,
    DataAssunzione DATE NOT NULL,
    DataCessazione DATE NULL,
    InquadramentoLivello VARCHAR(10) NOT NULL,
    TipoCCNL NVARCHAR(50) NOT NULL,
    PercentualePartTime DECIMAL(5,2) NOT NULL DEFAULT 100.00,
    CONSTRAINT FK_Contratti_Dipendenti FOREIGN KEY (ID_Dipendente) REFERENCES Dipendenti(ID_Dipendente) ON DELETE CASCADE,
    CONSTRAINT CK_Date_Contratto CHECK (DataCessazione IS NULL OR DataCessazione >= DataAssunzione)
);

-- 4. ELEMENTI RETRIBUTIVI FISSI (Collegamento 1-a-1 esteso per evitare tabelle giganti)
CREATE TABLE Voci_Retributive_Base (
    ID_Contratto INT PRIMARY KEY,
    PagaBaseOrariaMensilizzata DECIMAL(10,2) NOT NULL,
    IndennitaContingenza DECIMAL(10,2) NOT NULL,
    SuperminimoAssorbibile DECIMAL(10,2) NOT NULL DEFAULT 0.00,
    CONSTRAINT FK_Retribuzioni_Contratti FOREIGN KEY (ID_Contratto) REFERENCES Contratti(ID_Contratto) ON DELETE CASCADE
);

-- 5. TESTATE DEI CEDOLINI (Contabilità Generale)
CREATE TABLE Cedolini (
    ID_Cedolino INT IDENTITY(1,1) PRIMARY KEY,
    ID_Contratto INT NOT NULL,
    NumeroFoglio VARCHAR(20) UNIQUE NOT NULL,
    MeseCompetenza DATE NOT NULL, -- Memorizzato come primo giorno del mese (es. '2026-05-01')
    LordoInBusta DECIMAL(10,2) NOT NULL DEFAULT 0.00,
    ContributiLavoratore DECIMAL(10,2) NOT NULL DEFAULT 0.00,
    TrattenutaIRPEF DECIMAL(10,2) NOT NULL DEFAULT 0.00,
    NettoDaPagare DECIMAL(10,2) NOT NULL DEFAULT 0.00,
    CONSTRAINT FK_Cedolini_Contratti FOREIGN KEY (ID_Contratto) REFERENCES Contratti(ID_Contratto)
);

-- 6. DETTAGLIO ANALITICO CEDOLINO (La granularità atomica dei dati per Power BI / Report)
CREATE TABLE Dettaglio_Cedolino (
    ID_Dettaglio INT IDENTITY(1,1) PRIMARY KEY,
    ID_Cedolino INT NOT NULL,
    CodiceVoce VARCHAR(10) NOT NULL,
    QuantitaOreGiorni DECIMAL(6,2) NULL,
    TariffaBase DECIMAL(10,4) NULL,
    ImportoProgressivo DECIMAL(10,2) NOT NULL, -- Sempre positivo. Il segno è governato dal dizionario Config_Voci_Spesa
    CONSTRAINT FK_Dettaglio_Cedolini FOREIGN KEY (ID_Cedolino) REFERENCES Cedolini(ID_Cedolino) ON DELETE CASCADE,
    CONSTRAINT FK_Dettaglio_Voci_Spesa FOREIGN KEY (CodiceVoce) REFERENCES Config_Voci_Spesa(CodiceVoce)
);

-- 7. PROGRESSIVI CONTATORI (Ferie, Permessi, TFR)
CREATE TABLE Registri_Maturazione_Ferie (
    ID_Cedolino INT PRIMARY KEY,
    FerieMaturateMese DECIMAL(5,2) NOT NULL,
    FerieGoduteMese DECIMAL(5,2) NOT NULL,
    FerieResidueTotali DECIMAL(5,2) NOT NULL,
    TFR_MaturatoAnno DECIMAL(10,2) NOT NULL,
    CONSTRAINT FK_Ferie_Cedolini FOREIGN KEY (ID_Cedolino) REFERENCES Cedolini(ID_Cedolino) ON DELETE CASCADE
);
GO

