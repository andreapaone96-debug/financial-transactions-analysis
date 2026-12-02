
# Financial Transactions Analysis

## Descrizione del progetto

Progetto sviluppato durante il Master in Data Analytics per Finance presso ProfessionAI, finalizzato all'estrazione di indicatori chiave da un database di transazioni finanziarie.

L'obiettivo è analizzare l'attività di trading, individuando i periodi di maggiore operatività, i volumi medi scambiati, i clienti più attivi e gli asset maggiormente negoziati per numero di transazioni.

## Tecnologie utilizzate

- Python
- Pandas
- SQL
- MySQL
- SQLAlchemy
- PyMySQL

## Dataset

Il dataset comprende 1.000 transazioni finanziarie ed è stato fornito da ProfessionAI nell'ambito del percorso formativo.

## Metodologia

### 1. Acquisizione e qualità dei dati

- Importazione del dataset tramite Pandas.
- Esplorazione preliminare dei dati.
- Controllo dei valori nulli.
- Controllo dei duplicati.

### 2. Caricamento nel database

- Configurazione della connessione MySQL.
- Caricamento dei dati mediante SQLAlchemy.
- Verifica del numero di record importati.

### 3. Analisi SQL

- Esplorazione della struttura della tabella.
- Conversione dei tipi di dato.
- Individuazione dei giorni di maggiore attività.
- Distribuzione delle operazioni per fascia oraria.
- Calcolo dei volumi medi scambiati.
- Classificazione dei clienti per numero di operazioni.
- Conteggio delle operazioni BUY e SELL.
- Classificazione degli asset per numero di transazioni.
- Controllo incrociato dei conteggi.

## Competenze dimostrate

- Data Analysis
- Data Quality
- Database Management
- SQL Querying
- Data Aggregation
- Financial Analytics
- Integrazione Python e MySQL
- Problem Solving

## Struttura del repository

- main.py: acquisizione, controllo e caricamento dei dati.
- analisi_trading.sql: query SQL utilizzate per l'analisi.
- requirements.txt: dipendenze Python.
- README.md: documentazione del progetto.

## Istruzioni di esecuzione

1. Installare Python e MySQL.
2. Installare le dipendenze con:

   pip install -r requirements.txt

3. Creare un database MySQL chiamato progetto_trading.
4. Configurare le variabili d'ambiente DB_USER e DB_PASSWORD.
5. Eseguire il file main.py.
6. Selezionare il database progetto_trading ed eseguire
   le query contenute in analisi_trading.sql.

Attenzione: main.py sostituisce la tabella transazioni
se già esistente. Utilizzare un database di prova.

## Limiti e sviluppi futuri

Il progetto rappresenta un'applicazione didattica delle tecniche di analisi dei dati. Possibili sviluppi futuri comprendono l'introduzione di dashboard interattive, ulteriori indicatori finanziari e analisi temporali più approfondite.

## Autore

Andrea Paone

Junior Data Analyst

MSc in Economics & Management

Certificazione professionale in Data Analytics per Finance - ProfessionAI
