-- ==========================================
-- I - CREATION DE L'ENVIRONNEMENT DE TRAVAIL
-- ==========================================
-- 1) Création et Utilise l'entrepot WH_LOAD et le role ACCOUNTADMIN 
USE ROLE ACCOUNTADMIN;

CREATE WAREHOUSE IF NOT EXISTS WH_LOAD
WITH 
    WAREHOUSE_SIZE=LARGE
    AUTO_SUSPEND=60
    AUTO_RESUME=TRUE
    COMMENT='SPRINT03 : Examen Data Warehousing - SnowFlake et DBT';

USE WAREHOUSE WH_LOAD;

-- 2) Créer la base (music_db) et le schéma (public) si inexistant
CREATE DATABASE IF NOT EXISTS MUSIC_DB;
USE DATABASE MUSIC_DB;

CREATE SCHEMA IF NOT EXISTS PUBLIC;
USE SCHEMA PUBLIC;

-- Vérification 
SELECT CURRENT_DATABASE(), CURRENT_SCHEMA();

-- =========================================
-- II - FILE FORMAT
-- =========================================
-- Format classique "strict"
CREATE OR REPLACE FILE FORMAT CLASSIC_CSV
TYPE = CSV                              -- fichier au format .csv
RECORD_DELIMITER = '\n'                 -- chaque ligne se termine par un saut de ligne
FIELD_DELIMITER = ','                   -- les colonnes sont séparées par une virgules
SKIP_HEADER = 1                         -- ignore la 1ère ligne qui correspond au nom des colonnes
FIELD_OPTIONALLY_ENCLOSED_BY = '\"'     -- les champs sont encadrés par des guillemets
TRIM_SPACE = TRUE                       -- supprime les espaces autour des valeurs
NULL_IF = ('\\N', 'NULL', '')           -- Si le fichier contient \N NULL ou '' alors il est interprété comme NULL
ERROR_ON_COLUMN_COUNT_MISMATCH = TRUE;  -- respecte strictement le nombre de colonnes

-- Format spécifique si différence de colonnes entre la source et la table cible
CREATE OR REPLACE FILE FORMAT CSV_ERROR
TYPE = CSV                              -- fichier au format .csv
RECORD_DELIMITER = '\n'                 -- chaque ligne se termine par un saut de ligne
FIELD_DELIMITER = ','                   -- les colonnes sont séparées par une virgules
SKIP_HEADER = 1                         -- ignore la 1ère ligne qui correspond au nom des colonnes
FIELD_OPTIONALLY_ENCLOSED_BY = '\"'     -- les champs sont encadrés par des guillemets
TRIM_SPACE = TRUE                       -- supprime les espaces autour des valeurs
NULL_IF = ('\\N', 'NULL', '')           -- Si le fichier contient \N NULL ou '' alors il est interprété comme NULL
ERROR_ON_COLUMN_COUNT_MISMATCH = FALSE; -- Ignore les colonnes en plus et charqe que celles trouvées dans la table

-- =========================================
-- III - CREATION DES TABLES
-- =========================================
-- ARTIST
CREATE TABLE IF NOT EXISTS ARTIST (
    ARTISTID    NUMERIC  PRIMARY KEY,
    NAME        VARCHAR(255),
    BIRTHYEAR   NUMERIC,
    COUNTRY     VARCHAR(100)
);

-- ALBUM
CREATE TABLE IF NOT EXISTS ALBUM (
    ALBUMID     NUMERIC PRIMARY KEY,
    TITLE       VARCHAR(255),
    ARTISTID    NUMERIC,
    PROD_YEAR   NUMERIC,
    CD_YEAR     NUMERIC,
    FOREIGN KEY (ARTISTID) REFERENCES ARTIST(ARTISTID)
);

-- MEDIATYPE
CREATE TABLE IF NOT EXISTS MEDIATYPE (
    MEDIATYPEID NUMERIC PRIMARY KEY,
    NAME        VARCHAR(100)
);

-- GENRE
CREATE TABLE IF NOT EXISTS GENRE (
    GENREID     NUMERIC PRIMARY KEY,
    NAME        VARCHAR(100)
);

-- TRACK
CREATE TABLE IF NOT EXISTS TRACK (
    TRACKID         NUMERIC PRIMARY KEY,
    NAME            VARCHAR(255),
    MEDIATYPEID     NUMERIC,
    GENREID         NUMERIC,
    ALBUMID         NUMERIC,
    COMPOSER        VARCHAR(255),
    MILLISECONDS    NUMERIC,
    BYTES           NUMERIC,
    UNITPRICE       NUMERIC(10, 2),
    FOREIGN KEY(MEDIATYPEID)    REFERENCES MEDIATYPE(MEDIATYPEID),
    FOREIGN KEY(GENREID)        REFERENCES GENRE(GENREID),
    FOREIGN KEY(ALBUMID)        REFERENCES ALBUM(ALBUMID)
 );

-- PLAYLIST
CREATE TABLE IF NOT EXISTS PLAYLIST (
    PLAYLISTID  NUMERIC PRIMARY KEY,
    NAME        VARCHAR(255)
);

-- PLAYLISTTRACK
CREATE TABLE IF NOT EXISTS PLAYLISTTRACK (
    PLAYLISTID  NUMERIC,
    TRACKID     NUMERIC,
    FOREIGN KEY (PLAYLISTID) REFERENCES PLAYLIST(PLAYLISTID),
    FOREIGN KEY (TRACKID)    REFERENCES TRACK(TRACKID)
);

-- =========================================
-- IV - STAGE vers Bucket S3
-- =========================================
CREATE OR REPLACE STAGE music_stage
URL = 's3://course-snowflakes/sample/music/';
-- Contrôle liste des flux depuis music_stage;
LIST @music_stage;

-- =========================================
-- V - CHARGEMENT DES DONNEES
-- =========================================
COPY INTO ARTIST        
    FROM @music_stage/Artist.csv        
    FILE_FORMAT = (FORMAT_NAME='classic_csv') 
    ;
    
COPY INTO ALBUM         
    FROM @music_stage/Album.csv         
    FILE_FORMAT = (FORMAT_NAME='classic_csv')  
    ;
    
COPY INTO GENRE         
    FROM @music_stage/Genre.csv         
    FILE_FORMAT = (FORMAT_NAME='classic_csv') 
    ;
    
COPY INTO MEDIATYPE     
    FROM @music_stage/MediaType.csv     
    FILE_FORMAT = (FORMAT_NAME='classic_csv') 
    ;
    
COPY INTO PLAYLIST      
    FROM @music_stage/Playlist.csv      
    FILE_FORMAT = (FORMAT_NAME='classic_csv') 
    ;
    
COPY INTO PLAYLISTTRACK 
    FROM @music_stage/PlaylistTrack.csv 
    FILE_FORMAT = (FORMAT_NAME='classic_csv') 
    ;

-- Attention les colonnes de la source ne correspondent pas à la table du schema de destination
COPY INTO TRACK (TRACKID, NAME, MEDIATYPEID, GENREID, ALBUMID, COMPOSER, MILLISECONDS, BYTES, UNITPRICE)
     FROM (
        SELECT $1::NUMERIC           AS TRACKID,
               $2::VARCHAR           AS NAME,
               $4::NUMERIC           AS MEDIATYPEID, -- Colonne 4 du CVS d'origine 
               $5::NUMERIC           AS GENREID,     -- Colonne 5 du CVS d'origine
               $3::NUMERIC           AS ALBUMID,     -- Colonne 3 du CVS d'origine
               $6::VARCHAR           AS COMPOSER,
               $7::NUMERIC           AS MILLISECONDS,
               $8::NUMERIC           AS BYTES,
               $9::NUMERIC(10,2)     AS UNITPRICE
          FROM @music_stage/Track.csv 
          ) 
     FILE_FORMAT = (FORMAT_NAME='csv_error')
     ON_ERROR = 'CONTINUE'
     ;

-- Contrôle liste des tables dans music_db
SHOW TABLES IN SCHEMA MUSIC_DB.PUBLIC;