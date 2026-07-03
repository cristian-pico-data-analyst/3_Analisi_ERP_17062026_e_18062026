USE ERP_Payroll_System

-- Laboratorio pratico 
/* 
Il Direttore HR vuole un report che mostri solo i dipendenti che hanno guadaganto
più della media aziendale nel mese di maggio.
*/
-- JUNIOR mode
SELECT d.Cognome, d.Nome, c.NettoDaPagare
FROM Dipendenti d
    INNER JOIN Contratti co ON d.ID_Dipendente = co.ID_Dipendente
    INNER JOIN Cedolini c ON co.ID_Contratto = c.ID_Contratto
WHERE c.MeseCompetenza = '2026-05-01'
    AND c.NettoDaPagare > (
        --Subquery annidata nel WHERE per calcolare la media
        SELECT AVG(NettoDaPagare)
    FROM Cedolini
    WHERE MeseCompetenza = '2026-05-01'
    );

-- SENIOR mode
;WITH
    MediaMeseComeTabella
    AS
    (
        -- Step 1: Calcolo la media mensile e la isolo in una tabella temporanea
        SELECT AVG(NettoDaPagare) AS [Media Netto]
        FROM Cedolini
        WHERE MeseCompetenza = '2026-05-01'
    )
-- Step 2: Faccio la query principale usandoo il dato appena calcolato
SELECT d.Cognome, d.Nome, c.NettoDaPagare, [Media Netto]
FROM Dipendenti d
    INNER JOIN Contratti co ON d.ID_Dipendente = co.ID_Dipendente
    INNER JOIN Cedolini c ON co.ID_Contratto = c.ID_Contratto
CROSS JOIN MediaMeseComeTabella m
-- Unisco la CTE per
WHERE c.MeseCompetenza = '2026-05-01'
    AND c.NettoDaPagare > [Media Netto]

-- Esempio di Report Finanziario Complesso

;
WITH
    CostiMaggio
    AS
    (
        -- Prima CTE: Estrae i costi lordi per contratto
        SELECT ID_Contratto, SUM(LordoInBusta) AS [Lordo Contratto]
        FROM Cedolini
        WHERE MeseCompetenza = '2026-05-01'
        GROUP BY ID_Contratto
    ),
    AnagraficaCompleta
    AS
    (
        -- Seconda CTE: Unisce l'anagrafica ai contratti
        SELECT d.Cognome, d.Nome, co.ID_Contratto, co.TipoCCNL
        FROM Dipendenti d
            INNER JOIN Contratti co ON d.ID_Dipendente = co.ID_Dipendente
    )
-- Query Finale: Unisco le due CTE
SELECT A.Cognome, A.Nome, A.TipoCCNL, [Lordo Contratto]
FROM AnagraficaCompleta A
    INNER JOIN CostiMaggio C ON A.ID_Contratto = C.ID_Contratto

