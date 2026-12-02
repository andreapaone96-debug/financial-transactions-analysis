-- use progetto_trading;

-- esplorazione (1)

-- analisi prime 100 righe
select *
from transazioni
limit 100;

-- conteggio record
select count(*) as numero_operazioni
from transazioni;

-- verificare valori distinti
-- operazioni presenti
select  
distinct operazione,
count(operazione) as conteggio
from transazioni
group by operazione
order by conteggio;

-- ticker presenti
select  
distinct ticker
from transazioni;

-- controllo tipi di dato (2)
describe transazioni;

alter table transazioni
    modify column timestamp datetime;

describe transazioni;

-- MACRO RICHIESTE ---------------------------------------------------------------------------------------------------

-- PERIODI DI MAGGIORE ATTIVITA --------------------------------------------------------------------------------------
-- considero ad alta attività i giorni con almeno 6 operazioni
-- lavora sulle date per trovare il periodo di picco (5)
select 
month(timestamp) as month,
day(timestamp) as day,
count(operazione) as operazione
from transazioni
group by 
month,
day
having operazione >= 6
order by operazione desc;

-- Distribuzione delle operazioni per fascia oraria
select
    hour(timestamp) as ora,
    count(*) as numero_operazioni
from transazioni
group by hour(timestamp)
order by numero_operazioni desc;


-- VOLUME SCAMBIATO ---------------------------------------------------------------------------------------------------
-- definisci con precisione cosa stai mediando (3):
-- sto valutando il volume medio di scambio per operazion e id_cliente
select 
operazione,
id_cliente,
avg(volume) as volume_medio_scambiato
from transazioni
group by 
operazione,
id_cliente
order by id_cliente,
    volume_medio_scambiato desc;

-- OPERAZIONI PER CLIENTE ---------------------------------------------------------------------------------------------
-- usa group by per le classifiche, having per i filtri suggeriti (4)
select 
id_cliente,
operazione,
ticker,
count(operazione) as numero_operazioni
from transazioni
group by id_cliente,
        ticker,
        operazione;

-- Classifica dei clienti per numero di operazioni
select
    id_cliente,
    count(*) as numero_operazioni
from transazioni
group by id_cliente
order by numero_operazioni desc;

-- conteggio operazioni buy e sell
select 
sum(
    case 
        when operazione = 'BUY' then 1
        else 0
    end
) as conteggio_buy,
sum(
    case  
        when operazione = 'SELL' then 1
        else 0
    end
) as conteggio_sell
from transazioni;

-- ASSET PIU SCAMBIATO -------------------------------------------------------------------------------------------------

-- ticker piu scambiato
select 
ticker,
count(operazione) as numero_operazioni
from transazioni
group by ticker
order by numero_operazioni desc;

-- verifica i numeri con un controllo incrociato
select 
sum(numero_operazioni) as totale
from (
    select 
    id_cliente,
    count(operazione) as numero_operazioni
    from transazioni
    group by id_cliente
) as controllo;









