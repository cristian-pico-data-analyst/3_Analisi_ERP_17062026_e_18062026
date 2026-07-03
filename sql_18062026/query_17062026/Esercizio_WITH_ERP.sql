USE ERP_Payroll_System

-- Esercizio di verifica per gli studenti
/*
Usando la clausola WITH, crea una tabella virtuale che calcoli l'età esatta
di tutti i dipedenti. Poi, nella query principale, usate questatabella virtuale per fare la media
dell'età dei soli dipedenti che hanno un contratto attivo (ovvero dove DataCessazione IS NULL)
*/

;
WITH
    EtaDipendenti
    AS
    (
        SELECT ID_Dipendente, Nome, Cognome, DATEDIFF(YEAR, DataNascita, GETDATE()) -
        CASE 
            WHEN DATEADD(YEAR, DATEDIFF(YEAR, DataNascita, GETDATE()), DataNascita) > GETDATE()
            THEN 1
            ELSE 0
        END AS EtaAttuale
        FROM Dipendenti
    )
SELECT AVG(e.EtaAttuale) AS [Media Età]
--SELECT e.Nome, e.Cognome, co.DataCessazione, AVG(e.EtaAttuale) AS [Media Età]
FROM EtaDipendenti e
    INNER JOIN Contratti co ON e.ID_Dipendente = co.ID_Dipendente
WHERE co.DataCessazione IS NULL
--GROUP BY e.Nome, e.Cognome, co.DataCessazione