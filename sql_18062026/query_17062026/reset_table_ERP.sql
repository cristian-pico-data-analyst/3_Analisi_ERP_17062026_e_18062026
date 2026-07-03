USE ERP_Payroll_System;
GO

-- =========================================================================
-- 1. CANCELLAZIONE DATI (Ordine inverso per rispettare le Foreign Keys)
-- =========================================================================

DELETE FROM Dettaglio_Cedolino;
DELETE FROM Registri_Maturazione_Ferie;
DELETE FROM Cedolini;
DELETE FROM Voci_Retributive_Base;
DELETE FROM Contratti;
DELETE FROM Config_Voci_Spesa;
DELETE FROM Dipendenti;

-- =========================================================================
-- 2. RESET DEI CONTATORI IDENTITY (Per far ripartire gli ID da 1)
-- =========================================================================

-- Resetto a 0 così il prossimo inserimento sarà 1
DBCC CHECKIDENT ('Dettaglio_Cedolino', RESEED, 0);
DBCC CHECKIDENT ('Cedolini', RESEED, 0);
DBCC CHECKIDENT ('Contratti', RESEED, 0);
DBCC CHECKIDENT ('Dipendenti', RESEED, 0);
GO