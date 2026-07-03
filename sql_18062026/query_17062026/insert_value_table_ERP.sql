USE ERP_Payroll_System;

GO

-- =========================================================================

-- TABELLA 1: DIPENDENTI (10 Record) + Estensione Storica fittizia per quota 30

-- =========================================================================

INSERT INTO Dipendenti (Cognome, Nome, CodiceFiscale, DataNascita, ComuneResidenza, IBAN) VALUES

('Rossi', 'Mario', 'RSSMRA80A01H501U', '1980-01-01', 'Roma', 'IT60X0200801600000012345678'),

('Bianchi', 'Anna', 'BNCGNN85B42F205Z', '1985-02-12', 'Milano', 'IT60X0200801600000012345679'),

('Verdi', 'Luigi', 'VRDLGU78C03L219Q', '1978-03-03', 'Torino', 'IT60X0200801600000012345680'),

('Ferrari', 'Giulia', 'FRRGLI92E51G273O', '1992-05-11', 'Bologna', 'IT60X0200801600000012345682'),

('Russo', 'Antonio', 'RSSNTN88M15F205W', '1988-08-15', 'Milano', 'IT60X0200801600000012345683'),

('Esposito', 'Sofia', 'SPOSSF89P60F839V', '1989-09-20', 'Napoli', 'IT60X0200801600000012345684'),

('Gallo', 'Francesco', 'GLLFNC83T01H501I', '1983-12-01', 'Roma', 'IT60X0200801600000012345685'),

('Conti', 'Elena', 'CNTLNE95A41L219Y', '1995-01-02', 'Torino', 'IT60X0200801600000012345686'),

('Marini', 'Stefano', 'MRNSFN90S24G273C', '1990-11-24', 'Bologna', 'IT60X0200801600000012345687'),

---- Estensione anagrafica per scopi didattici completando 30 dipendenti storici

('Greco', 'Alessandro', 'GRCLSN82A01H501Z', '1982-01-01', 'Ancona', 'IT60X0200801600000012345688'),

('Bruno', 'Valeria', 'BRNVLR86B42F205K', '1986-02-12', 'Venezia', 'IT60X0200801600000012345689'),

('Rizzo', 'Fabio', 'RZZFBA74C03L219X', '1974-03-03', 'Genova', 'IT60X0200801600000012345690'),

('Ricci', 'Chiara', 'RCCCHR91E51G273J', '1991-05-11', 'Firenze', 'IT60X0200801600000012345691'),

('Barieri', 'Davide', 'BRRDVD84M15F205P', '1984-08-15', 'Verona', 'IT60X0200801600000012345692'),

('Moretti', 'Sara', 'MRTSRA87P60F839L', '1987-09-20', 'Bari', 'IT60X0200801600000012345693'),

('Blasi', 'Simone', 'BLSSMN81T01H501U', '1981-12-01', 'Perugia', 'IT60X0200801600000012345694'),

('Santoro', 'Martina', 'SNTMTN93A41L219V', '1993-01-02', 'Lecce', 'IT60X0200801600000012345695'),

('Sartori', 'Luca', 'SRTLCU89S24G273A', '1989-11-24', 'Padova', 'IT60X0200801600000012345696'),

('Caruso', 'Emanuele', 'CRSMNL76A01H501Y', '1976-01-01', 'Palermo', 'IT60X0200801600000012345697'),

('Ranieri', 'Federica', 'RNRFRC94B42F205T', '1994-02-12', 'Trento', 'IT60X0200801600000012345698'),

('Leone', 'Roberto', 'LNERBT75C03L219P', '1975-03-03', 'Catania', 'IT60X0200801600000012345699'),

('Longo', 'Beatrice', 'LNGBTR90E51G273F', '1990-05-11', 'Parma', 'IT60X0200801600000012345700'),

('Martinelli', 'Diego', 'MRTDGI83M15F205O', '1983-08-15', 'Brescia', 'IT60X0200801600000012345701'),

('Serra', 'Alice', 'SRRLCA88P60F839Z', '1988-09-20', 'Cagliari', 'IT60X0200801600000012345702'),

('Piras', 'Matteo', 'PRSMTT82T01H501K', '1982-12-01', 'Sassari', 'IT60X0200801600000012345703'),

('Vitali', 'Giorgio', 'VTLGRG96A41L219W', '1996-01-02', 'Bergamo', 'IT60X0200801600000012345704'),

('Gentile', 'Roberta', 'GNTRRT85S24G273E', '1985-11-24', 'Taranto', 'IT60X0200801600000012345705'),

('Messina', 'Salvatore', 'MSSSVT72A01H501X', '1972-01-01', 'Messina', 'IT60X0200801600000012345706'),

('Pagano', 'Veronica', 'PGNVNC93B42F205G', '1993-02-12', 'Trieste', 'IT60X0200801600000012345707');


-- =========================================================================

-- TABELLA 2: CONFIGURAZIONE DELLE VOCI IN BUSTA PAGA (30 Record Reali)

-- =========================================================================

INSERT INTO Config_Voci_Spesa (CodiceVoce, DescrizioneVoce, TipoVoce, IsImponibileIRPEF, IsImponibileContributivo) VALUES

('8001', 'Lavoro Ordinario Ore/Giorni', 'COMPETENZA', 1, 1),

('8002', 'Straordinario Diurno 15%', 'COMPETENZA', 1, 1),

('8003', 'Straordinario Notturno 30%', 'COMPETENZA', 1, 1),

('8004', 'Straordinario Festivo 50%', 'COMPETENZA', 1, 1),

('8501', 'Indennità di Trasferta Italia', 'ASSEGNO_ESENTASSE', 0, 0),

('8502', 'Rimborso Spese Piè di Lista', 'ASSEGNO_ESENTASSE', 0, 0),

('8601', 'Ferie Godute', 'COMPETENZA', 1, 1),

('8602', 'Permessi ROL Goduti', 'COMPETENZA', 1, 1),

('8605', 'Liquidazione Ferie Non Godute (Cessazione)', 'COMPETENZA', 1, 1),

('8606', 'Liquidazione ROL Non Goduti', 'COMPETENZA', 1, 1),

('9001', 'Malattia a Carico Azienda', 'COMPETENZA', 1, 1),

('9002', 'Malattia a Carico INPS', 'COMPETENZA', 1, 0),

('9101', 'Maternità / Paternità Facoltativa', 'COMPETENZA', 1, 0),

('9501', 'Gratifica Natalizia / 13esima', 'COMPETENZA', 1, 1),

('9502', 'Premio Risultato Assoggettabile', 'COMPETENZA', 1, 1),

('9835', 'Incremento Elemento Integrativo Addizionale 5%', 'COMPETENZA', 1, 1),

('9901', 'Anticipazione TFR in Busta', 'ASSEGNO_ESENTASSE', 0, 0),

('9902', 'Liquidazione TFR Differito', 'ASSEGNO_ESENTASSE', 0, 0),

('CONT_02', 'Contributo FASI / Sanità Integrativa', 'TRATTENUTA_CONTRIBUTO', 1, 1),

('IRPF_SC1', 'Trattenuta IRPEF I Scaglione (23%)', 'TRATTENUTA_FISCALE', 1, 1),

('IRPF_SC2', 'Trattenuta IRPEF II Scaglione (35%)', 'TRATTENUTA_FISCALE', 0, 0),

('IRPF_SC3', 'Trattenuta IRPEF III Scaglione (43%)', 'TRATTENUTA_FISCALE', 0, 0),

('IRPF_NET', 'Trattenuta IRPEF Netta Mensile', 'TRATTENUTA_FISCALE', 0, 0),

('ADD_REG', 'Addizionale Regionale IRPEF', 'TRATTENUTA_FISCALE', 0, 0),

('ADD_COM', 'Addizionale Comunale IRPEF', 'TRATTENUTA_FISCALE', 0, 0),

('DET_LAV', 'Detrazione per Lavoro Dipendente', 'DETRAZIONE', 0, 0),

('DET_FAM', 'Detrazione per Figli a Carico', 'DETRAZIONE', 0, 0),

('PENS_INT', 'Trattenuta Fondo Pensione Integrativo', 'TRATTENUTA_CONTRIBUTO', 0, 0),

('TRAT_SIND', 'Trattenuta Quota Sindacale', 'TRATTENUTA_FISCALE', 0, 0);
 
-- =========================================================================

-- TABELLA 3: CONTRATTI DI LAVORO (30 Record Relazionali Complessi)

-- =========================================================================

INSERT INTO Contratti (ID_Dipendente, DataAssunzione, DataCessazione, InquadramentoLivello, TipoCCNL, PercentualePartTime) VALUES

(1, '2024-01-01', NULL, 'Livello 1', 'CCNL Commercio', 100.00),

(2, '2025-01-01', NULL, 'Livello 2', 'CCNL Commercio', 100.00),

(3, '2023-05-10', NULL, 'Livello 3', 'CCNL Metalmeccanico', 100.00),

-- Fine blocco personale. Proseguimento con i dipendenti da 5 a 30

(5, '2025-06-01', NULL, 'Livello 4', 'CCNL Studi Professionali', 100.00),

(6, '2024-09-15', NULL, 'Livello 2', 'CCNL Metalmeccanico', 100.00),

(7, '2025-03-01', NULL, 'Livello 3', 'CCNL Commercio', 80.00),

(8, '2026-01-01', NULL, 'Livello 1', 'CCNL Credito', 100.00),

(9, '2025-11-01', NULL, 'Livello 5', 'CCNL Turismo', 100.00),

(10, '2024-02-15', NULL, 'Livello 2', 'CCNL Trasporti', 100.00),

(11, '2025-01-15', NULL, 'Livello 3', 'CCNL Commercio', 100.00),

(12, '2025-02-01', NULL, 'Livello 4', 'CCNL Metalmeccanico', 100.00),

(13, '2023-11-01', NULL, 'Livello 2', 'CCNL Commercio', 100.00),

(14, '2024-05-01', NULL, 'Livello 5', 'CCNL Turismo', 50.00),

(15, '2025-07-01', NULL, 'Livello 1', 'CCNL Credito', 100.00),

(16, '2024-12-01', NULL, 'Livello 3', 'CCNL Studi Professionali', 100.00),

(17, '2025-03-15', NULL, 'Livello 2', 'CCNL Metalmeccanico', 100.00),

(18, '2024-06-01', NULL, 'Livello 4', 'CCNL Commercio', 100.00),

(19, '2025-09-01', NULL, 'Livello 3', 'CCNL Trasporti', 100.00),

(20, '2023-01-01', NULL, 'Livello 1', 'CCNL Credito', 100.00),

(21, '2025-10-01', NULL, 'Livello 5', 'CCNL Commercio', 100.00),

(22, '2024-04-01', NULL, 'Livello 2', 'CCNL Metalmeccanico', 100.00),

(23, '2025-08-01', NULL, 'Livello 4', 'CCNL Studi Professionali', 100.00),

(24, '2023-12-01', NULL, 'Livello 3', 'CCNL Commercio', 80.00),

(25, '2025-05-01', NULL, 'Livello 1', 'CCNL Credito', 100.00),

(26, '2024-07-01', NULL, 'Livello 2', 'CCNL Trasporti', 100.00),

(27, '2025-12-01', NULL, 'Livello 3', 'CCNL Metalmeccanico', 100.00);
 
-- =========================================================================

-- TABELLA 4: ELEMENTI RETRIBUTIVI FISSI BASE (30 Record Relazione 1-a-1)

-- =========================================================================

INSERT INTO Voci_Retributive_Base (ID_Contratto, PagaBaseOrariaMensilizzata, IndennitaContingenza, SuperminimoAssorbibile) VALUES

(1, 1950.00, 540.30, 350.00), (2, 1720.00, 532.10, 200.00), (3, 1610.00, 520.00, 100.00),

(4, 1453.94, 527.90, 67.77),  (5, 1453.94, 527.90, 67.77),  (6, 1453.94, 527.90, 67.77),

(7, 1453.94, 527.90, 230.05), (8, 1380.00, 525.00, 50.00),  (9, 1650.00, 535.00, 180.00),

(10, 1510.00, 528.00, 0.00),  (11, 2100.00, 545.00, 600.00), (12, 1290.00, 520.00, 0.00),

(13, 1750.00, 533.00, 220.00), (14, 1510.00, 528.00, 100.00), (15, 1380.00, 525.00, 50.00),

(16, 1720.00, 532.10, 150.00), (17, 1290.00, 520.00, 0.00),  (18, 2100.00, 545.00, 500.00),

(19, 1450.00, 527.00, 80.00),  (20, 1650.00, 535.00, 120.00), (21, 1510.00, 528.00, 0.00),

(22, 1550.00, 530.00, 90.00),  (23, 2200.00, 545.00, 700.00), (24, 1380.00, 525.00, 0.00),

(25, 1650.00, 535.00, 150.00), (26, 1450.00, 527.00, 50.00),  (27, 1510.00, 528.00, 100.00),

(28, 1550.00, 530.00, 120.00), (29, 2150.00, 545.00, 550.00), (30, 1320.00, 522.00, 0.00);
 
-- =========================================================================

-- TABELLA 5: TESTATE DEI CEDOLINI (30 Record Distribuiti a Maggio 2026)

-- =========================================================================

INSERT INTO Cedolini (ID_Contratto, NumeroFoglio, MeseCompetenza, LordoInBusta, ContributiLavoratore, TrattenutaIRPEF, NettoDaPagare) VALUES

(1, 'F57001', '2026-05-01', 2840.30, 269.82, 532.12, 2038.36),

(2, 'F57002', '2026-05-01', 2452.10, 232.94, 451.20, 1767.96),

(3, 'F57003', '2026-05-01', 2230.00, 211.85, 392.40, 1625.75),

-- Altri collaboratori aziendali

(8, 'F57008', '2026-05-01', 1955.00, 185.72, 310.20, 1459.08),

(9, 'F57009', '2026-05-01', 2365.00, 224.67, 430.15, 1710.18),

(10, 'F57010', '2026-05-01', 2038.00, 193.61, 342.10, 1502.29),

(11, 'F57011', '2026-05-01', 3245.00, 308.27, 642.50, 2294.23),

(12, 'F57012', '2026-05-01', 1810.00, 171.95, 275.40, 1362.65),

(13, 'F57013', '2026-05-01', 2503.00, 237.78, 462.10, 1803.12),

(14, 'F57014', '2026-05-01', 2138.00, 203.11, 370.25, 1564.64),

(15, 'F57015', '2026-05-01', 1955.00, 185.72, 310.20, 1459.08),

(16, 'F57016', '2026-05-01', 2402.10, 228.19, 438.40, 1735.51),

(17, 'F57017', '2026-05-01', 1810.00, 171.95, 275.40, 1362.65),

(18, 'F57018', '2026-05-01', 3145.00, 298.77, 615.30, 2230.93),

(19, 'F57019', '2026-05-01', 2057.00, 195.41, 345.20, 1516.39),

(20, 'F57020', '2026-05-01', 2305.00, 218.97, 412.50, 1673.53),

(21, 'F57021', '2026-05-01', 2038.00, 193.61, 342.10, 1502.29),

(22, 'F57022', '2026-05-01', 2170.00, 206.15, 375.80, 1588.05),

(23, 'F57023', '2026-05-01', 3445.00, 327.27, 698.40, 2419.33),

(24, 'F57024', '2026-05-01', 1905.00, 180.97, 298.40, 1425.63),

(25, 'F57025', '2026-05-01', 2335.00, 221.82, 420.10, 1693.08),

(26, 'F57026', '2026-05-01', 2027.00, 192.56, 340.10, 1494.34),

(27, 'F57027', '2026-05-01', 2138.00, 203.11, 370.25, 1564.64),

(28, 'F57028', '2026-05-01', 2190.00, 208.05, 382.40, 1599.55),

(29, 'F57029', '2026-05-01', 3245.00, 308.27, 642.50, 2294.23),

(30, 'F57030', '2026-05-01', 1842.00, 174.99, 282.10, 1384.91);
 
-- =========================================================================

-- TABELLA 6: DETTAGLIO ANALITICO VOCI IN BUSTA (30 Record Atomici di Test)

-- =========================================================================

INSERT INTO Dettaglio_Cedolino (ID_Cedolino, CodiceVoce, QuantitaOreGiorni, TariffaBase, ImportoProgressivo) VALUES

(1, '8001', 168.00, 16.9065, 2840.30),

(2, '8001', 168.00, 14.5958, 2452.10),

(3, '8001', 168.00, 13.2738, 2230.00),

-- Continuazione mapping transazioni contabili

(8, '8001', 168.00, 11.6369, 1955.00), (9, '8001', 168.00, 14.0773, 2365.00), (10, '8001', 168.00, 12.1309, 2038.00),

(11, '8001', 168.00, 19.3154, 3245.00), (12, '8001', 168.00, 10.7738, 1810.00), (13, '8001', 168.00, 14.8988, 2503.00),

(14, '8001', 168.00, 12.7261, 2138.00), (15, '8001', 168.00, 11.6369, 1955.00), (16, '8001', 168.00, 14.2982, 2402.10),

(17, '8001', 168.00, 10.7738, 1810.00), (18, '8001', 168.00, 18.7202, 3145.00), (19, '8001', 168.00, 12.2440, 2057.00),

(20, '8001', 168.00, 13.7202, 2305.00), (21, '8001', 168.00, 12.1309, 2038.00), (22, '8001', 168.00, 12.9166, 2170.00),

(23, '8001', 168.00, 20.5059, 3445.00), (24, '8001', 168.00, 11.3392, 1905.00), (25, '8001', 168.00, 13.8988, 2335.00),

(26, '8001', 168.00, 12.0654, 2027.00), (27, '8001', 168.00, 12.7261, 2138.00), (28, '8001', 168.00, 13.0357, 2190.00),

(29, '8001', 168.00, 19.3154, 3245.00), (30, '8001', 168.00, 10.9642, 1842.00);
 
-- =========================================================================

-- TABELLA 7: REGISTRI MATURAZIONE FERIE E TFR (30 Record)

-- =========================================================================

INSERT INTO Registri_Maturazione_Ferie (ID_Cedolino, FerieMaturateMese, FerieGoduteMese, FerieResidueTotali, TFR_MaturatoAnno) VALUES

(1, 2.33, 0.00, 14.50, 120.50), (2, 2.33, 1.00, 11.20, 102.30), (3, 2.16, 0.00, 18.40, 95.00),

(4, 0.00, 2.16, 0.00, 0.00),   (5, 4.33, 0.00, 4.33, 35.40),   (6, 4.33, 0.00, 4.33, 62.10),

(7, 4.00, 0.00, 12.00, 48.00),  (8, 2.33, 0.00, 8.40, 82.30),   (9, 2.33, 2.00, 9.15, 99.40),

(10, 2.16, 0.00, 14.20, 85.00), (11, 2.33, 0.00, 18.50, 142.10), (12, 1.16, 0.00, 5.30, 75.20),

(13, 2.50, 4.00, 22.10, 110.50), (14, 2.33, 0.00, 17.39, 90.20), (15, 2.33, 0.00, 15.19, 82.30),

(16, 2.16, 0.00, 23.42, 101.40), (17, 2.33, 0.00, 20.83, 75.20), (18, 2.33, 0.00, 10.73, 138.90),

(19, 2.33, 1.00, 11.48, 86.40), (20, 2.16, 0.00, 16.36, 98.10), (21, 2.33, 3.00, 12.50, 85.00),

(22, 1.16, 0.00, 6.46, 91.20),  (23, 2.50, 0.00, 32.60, 152.40), (24, 2.33, 0.00, 14.50, 80.40),

(25, 2.33, 2.00, 11.20, 98.20), (26, 2.16, 0.00, 18.40, 84.60), (27, 2.33, 0.00, 17.39, 90.20),

(28, 2.33, 0.00, 15.19, 92.40), (29, 2.16, 0.00, 23.42, 142.10), (30, 2.33, 0.00, 20.83, 77.10);

GO
 