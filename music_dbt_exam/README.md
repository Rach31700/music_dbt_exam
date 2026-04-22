-----------------------------------------------------------------------------------------------------------------------------
-- README.md décrit tout le process réalisé via le terminal de VSCode depuis la machine virtuelle Liora 
-----------------------------------------------------------------------------------------------------------------------------
Vous trouverez également le fichier doc.txt expliquant l'examen et le script sql pour snowflake music_snowflake_init 
qui réintialise tout le projet déjà réalisé sur l'évalution Snowflake.

Sur le site GitHub : -- Initialisation du repertoire music_dbt_exam dans GitHub 
-----------------------------------------------------------------------------------------------
Depuis le terminal VScode connecté à la VM Liora :

ubuntu@ip-172-31-34-93:~$ echo "# music_dbt_exam" >> README.md
ubuntu@ip-172-31-34-93:~$ ls
README.md  dbt-env  demo_dbt  logs
ubuntu@ip-172-31-34-93:~$ cat README.md
# music_dbt_exam
ubuntu@ip-172-31-34-93:~$ git init
hint: Using 'master' as the name for the initial branch. This default branch name
hint: is subject to change. To configure the initial branch name to use in all
hint: of your new repositories, which will suppress this warning, call:
hint: 
hint:   git config --global init.defaultBranch <name>
hint: 
hint: Names commonly chosen instead of 'master' are 'main', 'trunk' and
hint: 'development'. The just-created branch can be renamed via this command:
hint: 
hint:   git branch -m <name>
Initialized empty Git repository in /home/ubuntu/.git/
ubuntu@ip-172-31-34-93:~$ git add README.md
ubuntu@ip-172-31-34-93:~$ git commit -m "1er commit"
[master (root-commit) 36d9036] 1er commit
 Committer: Ubuntu <ubuntu@ip-172-31-34-93.eu-west-1.compute.internal>
Your name and email address were configured automatically based
on your username and hostname. Please check that they are accurate.
You can suppress this message by setting them explicitly:

    git config --global user.name "Your Name"
    git config --global user.email you@example.com

After doing this, you may fix the identity used for this commit with:

    git commit --amend --reset-author

 1 file changed, 1 insertion(+)
 create mode 100644 README.md
ubuntu@ip-172-31-34-93:~$ git branch -M main
ubuntu@ip-172-31-34-93:~$ git remote add origin https://github.com/Rach31700/music_dbt_exam.git
ubuntu@ip-172-31-34-93:~$ git push -u origin main
Enumerating objects: 3, done.
Counting objects: 100% (3/3), done.
Writing objects: 100% (3/3), 246 bytes | 246.00 KiB/s, done.
Total 3 (delta 0), reused 0 (delta 0), pack-reused 0
To https://github.com/Rach31700/music_dbt_exam.git
 * [new branch]      main -> main
branch 'main' set up to track 'origin/main'.

-- Activation de l'environnement virtuel pour dbt
ubuntu@ip-172-31-34-93:~$ source dbt-env/bin/activate
(dbt-env) ubuntu@ip-172-31-34-93:~$ 

-- Initialisation du projet dbt music_dbt_exam
(dbt-env) ubuntu@ip-172-31-34-93:~$ dbt init music_dbt_exam
07:28:57  Running with dbt=1.11.8
07:28:57  
Your new dbt project "music_dbt_exam" was created!

For more information on how to configure the profiles.yml file,
please consult the dbt documentation here:

  https://docs.getdbt.com/docs/configure-your-profile

One more thing:

Need help? Don't hesitate to reach out to us via GitHub issues or on Slack:

  https://community.getdbt.com/

Happy modeling!

07:28:57  Setting up your profile.
Which database would you like to use?
[1] bigquery
[2] postgres
[3] snowflake
[4] redshift

(Don't see the one you want? https://docs.getdbt.com/docs/available-adapters)

Enter a number: 3
account (https://<this_value>.snowflakecomputing.com): gtknakz-fg94948
user (dev username): IAK
[1] password
[2] keypair
[3] sso
Desired authentication type option (enter a number): 1
password (dev password): 
role (dev role): ACCOUNTADMIN
warehouse (warehouse name): WH_LOAD
database (default database that dbt will build objects in): MUSIC_DB
schema (default schema that dbt will build objects in): PUBLIC
threads (1 or more) [1]: 4
07:33:39  Profile music_dbt_exam written to /home/ubuntu/.dbt/profiles.yml using target's profile_template.yml and your supplied values. Run 'dbt debug' to validate the connection.

-- Validation de la création du projet dbt
(dbt-env) ubuntu@ip-172-31-34-93:~$dbt debug

-- Structuration du dossier music_dbt_exam
(dbt-env) ubuntu@ip-172-31-34-93:~/music_dbt_exam/models$ mkdir sources
(dbt-env) ubuntu@ip-172-31-34-93:~/music_dbt_exam/models$ mkdir marts
(dbt-env) ubuntu@ip-172-31-34-93:~/music_dbt_exam/models$ mkdir marts/dimensions
(dbt-env) ubuntu@ip-172-31-34-93:~/music_dbt_exam/models$ mkdir marts/facts
(dbt-env) ubuntu@ip-172-31-34-93:~/music_dbt_exam/models$ mkdir analytics
(dbt-env) ubuntu@ip-172-31-34-93:~/music_dbt_exam$ tree
.
├── README.md
├── analyses
├── dbt_project.yml
├── macros
├── models
│   ├── analytics
│   ├── marts
│   │   ├── dimensions
│   │   └── facts
│   └── sources
├── seeds
├── snapshots
└── tests

-- Création du profil vers Snowflake
(dbt-env) ubuntu@ip-172-31-34-93:~/.dbt$ nano profiles.yml
(dbt-env) ubuntu@ip-172-31-34-93:~/.dbt$ cat profiles.yml
music_dbt_exam:
  outputs:
    dev:
      type: snowflake
      account: gtknakz-fg94948
      user: IAK
      password: Kali!1969Kali!
      role: ACCOUNTADMIN
      database: MUSIC_DB
      schema: STAR_SCHEMA
      warehouse: WH_LOAD
      threads: 4
  target: dev

-- Création des modèles du projet
(dbt-env) ubuntu@ip-172-31-34-93:~/music_dbt_exam$ touch dbt_project.yml
(dbt-env) ubuntu@ip-172-31-34-93:~/music_dbt_exam$ nano dbt_project.yml
(dbt-env) ubuntu@ip-172-31-34-93:~/music_dbt_exam$ cat dbt_project.yml

name: 'music_dbt_exam'
version: '1.0.0'

profile: 'music_dbt_exam'

# These configurations specify where dbt should look for different types of files.
# The `model-paths` config, for example, states that models in this project can be
# found in the "models/" directory. You probably won't need to change these!
model-paths: ["models"]
analysis-paths: ["analyses"]
test-paths: ["tests"]
seed-paths: ["seeds"]
macro-paths: ["macros"]
snapshot-paths: ["snapshots"]
target-path: "target"

clean-targets:         # directories to be removed by `dbt clean`
  - "target"
  - "dbt_packages"

# Configuring models
models:
  music_dbt_exam:
    # Config indicated by + and applies to all files under models/
    marts:
      +materialized: table
      +tags: ["star_schema"] 
    analytics:
      +materialized: view
      +tags: ["analytics_exam"] 
(dbt-env) ubuntu@ip-172-31-34-93:~/music_dbt_exam$ 

-- Creation source des tables dans schema : 
(dbt-env) ubuntu@ip-172-31-34-93:~/music_dbt_exam/models/sources$ touch schema.yml
(dbt-env) ubuntu@ip-172-31-34-93:~/music_dbt_exam/models/sources$ nano schema.yml
(dbt-env) ubuntu@ip-172-31-34-93:~/music_dbt_exam/models/sources$ cat schema.yml

version: 2

Sources:
  - name: music
    description: "Données musicales chargées depuis le bucket S3 dans snowflake"
    database: MUSIC_DB
    schema: PUBLIC
    tables:
      - name: ALBUM
      - name: ARTIST 
      - name: GENRE 
      - name: MEDIATYPE
      - name: PLAYLIST
      - name: PLAYLISTTRACK
      - name: TRACK
(dbt-env) ubuntu@ip-172-31-34-93:~/music_dbt_exam/models/sources$ 

-- Création des différents modèles pour tables de dimensions dans marts/dimensions : 
-- dim_artist.sql
(dbt-env) ubuntu@ip-172-31-34-93:~/music_dbt_exam/models/marts/dimensions$ touch dim_artist.sql
(dbt-env) ubuntu@ip-172-31-34-93:~/music_dbt_exam/models/marts/dimensions$ nano dim_artist.sql
(dbt-env) ubuntu@ip-172-31-34-93:~/music_dbt_exam/models/marts/dimensions$ cat dim_artist.sql
{{config(materialized='table', tags=['star_schema'])}}
select artistid as artist_id,
       name as artist_name,
       birthyear,
       country
  from {{source('music', 'ARTIST')}}

-- dim_album.sql
(dbt-env) ubuntu@ip-172-31-34-93:~/music_dbt_exam/models/marts/dimensions$ touch dim_album.sql
(dbt-env) ubuntu@ip-172-31-34-93:~/music_dbt_exam/models/marts/dimensions$ nano dim_album.sql
(dbt-env) ubuntu@ip-172-31-34-93:~/music_dbt_exam/models/marts/dimensions$ cat dim_album.sql
{{config(materialized='table', tags=['star_schema'])}}
select a.albumid as album_id,
       a.title as album_title,
       da.artist_id,
       a.prod_year,
       a.cd_year
  from {{source('music', 'ALBUM')}} a
  join {{ref('dim_artist')}} da
    on da.artist_id = a.artistid

-- dim_genre.sql
(dbt-env) ubuntu@ip-172-31-34-93:~/music_dbt_exam/models/marts/dimensions$ touch dim_genre.sql
(dbt-env) ubuntu@ip-172-31-34-93:~/music_dbt_exam/models/marts/dimensions$ nano dim_genre.sql
(dbt-env) ubuntu@ip-172-31-34-93:~/music_dbt_exam/models/marts/dimensions$ cat dim_genre.sql
{{config(materialized='table', tags=['star_schema'])}}
select genreid as genre_id,
       name as genre_name
  from {{source('music', 'GENRE')}}

-- dim_mediatype.sql
(dbt-env) ubuntu@ip-172-31-34-93:~/music_dbt_exam/models/marts/dimensions$ touch dim_mediatype.sql
(dbt-env) ubuntu@ip-172-31-34-93:~/music_dbt_exam/models/marts/dimensions$ nano dim_mediatype.sql
(dbt-env) ubuntu@ip-172-31-34-93:~/music_dbt_exam/models/marts/dimensions$ cat dim_mediatype.sql
{{config(materialized='table', tags=['star_schema'])}}
select mediatypeid as mediatype_id,
       name as mediatype_name
  from {{source('music', 'MEDIATYPE')}}

-- dim_playlist.sql
(dbt-env) ubuntu@ip-172-31-34-93:~/music_dbt_exam/models/marts/dimensions$ touch dim_playlist.sql
(dbt-env) ubuntu@ip-172-31-34-93:~/music_dbt_exam/models/marts/dimensions$ nano dim_playlist.sql
(dbt-env) ubuntu@ip-172-31-34-93:~/music_dbt_exam/models/marts/dimensions$ cat dim_playlist.sql
{{config(materialized='table', tags=['star_schema'])}}
select playlistid as playlist_id,
       name as playlist_name
  from {{source('music', 'PLAYLIST')}}

-- dim_track.sql
(dbt-env) ubuntu@ip-172-31-34-93:~/music_dbt_exam/models/marts/dimensions$ touch dim_track.sql
(dbt-env) ubuntu@ip-172-31-34-93:~/music_dbt_exam/models/marts/dimensions$ nano dim_track.sql
(dbt-env) ubuntu@ip-172-31-34-93:~/music_dbt_exam/models/marts/dimensions$ cat dim_track.sql
{{config(materialized='table', tags=['star_schema'])}}
select t.trackid as track_id,
       t.name as track_name,
       t.composer,
       da.album_id,
       dg.genre_id,
       dm.mediatype_id
from {{source('music', 'TRACK')}} t
join {{ref('dim_album')}} da
  on da.album_id = t.albumid
join {{ref('dim_genre')}} dg
  on dg.genre_id = t.genreid
join {{ref('dim_mediatype')}} dm
  on dm.mediatype_id = t.mediatypeid

-- Création du modèle pour table de fait dans marts/facts : 
-- fac_track_playlist.sql
(dbt-env) ubuntu@ip-172-31-34-93:~/music_dbt_exam/models/marts/facts$ touch fac_track_playlist.sql
(dbt-env) ubuntu@ip-172-31-34-93:~/music_dbt_exam/models/marts/facts$ nano fac_track_playlist.sql
(dbt-env) ubuntu@ip-172-31-34-93:~/music_dbt_exam/models/marts/facts$ cat fac_track_playlist.sql
{{config(materialized='table', tags=['star_shema'])}}
select dt.track_id,
       dp.playlist_id,
       t.milliseconds,
       t.bytes,
       t.unitprice as unit_price
from {{source('music', 'TRACK')}} t
join {{ref('dim_track')}} dt
  on dt.track_id = t.trackid
join {{source('music', 'PLAYLISTTRACK')}} pt
  on pt.trackid = t.trackid
join {{ref('dim_playlist')}} dp
  on dp.playlist_id = pt.playlistid

-- Vérification création des modèles :
(dbt-env) ubuntu@ip-172-31-34-93:~/music_dbt_exam$ dbt debug
10:06:12  Running with dbt=1.11.8
10:06:12  dbt version: 1.11.8
10:06:12  python version: 3.12.3
10:06:12  python path: /home/ubuntu/dbt-env/bin/python3
10:06:12  os info: Linux-6.14.0-1011-aws-x86_64-with-glibc2.39
10:06:14  Using profiles dir at /home/ubuntu/.dbt
10:06:14  Using profiles.yml file at /home/ubuntu/.dbt/profiles.yml
10:06:14  Using dbt_project.yml file at /home/ubuntu/music_dbt_exam/dbt_project.yml
10:06:14  adapter type: snowflake
10:06:14  adapter version: 1.11.4
10:06:14  Configuration:
10:06:14    profiles.yml file [OK found and valid]
10:06:14    dbt_project.yml file [OK found and valid]
10:06:14  Required dependencies:
10:06:14   - git [OK found]

10:06:14  Connection:
10:06:14    account: gtknakz-fg94948
10:06:14    user: IAK
10:06:14    database: MUSIC_DB
10:06:14    warehouse: WH_LOAD
10:06:14    role: ACCOUNTADMIN
10:06:14    schema: STAR_SCHEMA
10:06:14    authenticator: None
10:06:14    oauth_client_id: None
10:06:14    query_tag: None
10:06:14    client_session_keep_alive: False
10:06:14    host: None
10:06:14    port: None
10:06:14    proxy_host: None
10:06:14    proxy_port: None
10:06:14    protocol: None
10:06:14    connect_retries: 1
10:06:14    connect_timeout: None
10:06:14    retry_on_database_errors: False
10:06:14    retry_all: False
10:06:14    insecure_mode: False
10:06:14    reuse_connections: True
10:06:14    s3_stage_vpce_dns_name: None
10:06:14    platform_detection_timeout_seconds: 0.0
10:06:14  Registered adapter: snowflake=1.11.4
10:06:16    Connection test: [OK connection ok]

(dbt-env) ubuntu@ip-172-31-34-93:~/music_dbt_exam$ tree
.
├── README.md
├── analyses
├── dbt_project.yml
├── logs
│   └── dbt.log
├── macros
├── models
│   ├── analytics
│   ├── marts
│   │   ├── dimensions
│   │   │   ├── dim_album.sql
│   │   │   ├── dim_artist.sql
│   │   │   ├── dim_genre.sql
│   │   │   ├── dim_mediatype.sql
│   │   │   ├── dim_playlist.sql
│   │   │   └── dim_track.sql
│   │   └── facts
│   │       └── fac_track_playlist.sql
│   └── sources
│       └── schema.yml
├── seeds
├── snapshots
└── tests

13 directories, 11 files

-- création des vues d'analyse pour les 11 questions de l'examen : 
-- QUESTION 01 : q01_albums_multi_cd.sql
(dbt-env) ubuntu@ip-172-31-34-93:~/music_dbt_exam$ cd models/analytics
(dbt-env) ubuntu@ip-172-31-34-93:~/music_dbt_exam/models/analytics$ touch q01_albums_multi_cd.sql
(dbt-env) ubuntu@ip-172-31-34-93:~/music_dbt_exam/models/analytics$ nano  q01_albums_multi_cd.sql
(dbt-env) ubuntu@ip-172-31-34-93:~/music_dbt_exam/models/analytics$ cat  q01_albums_multi_cd.sql
select distinct album_title
  from {{ref('dim_album')}}
 where cd_year > 1

-- QUESTION 02 : q02_tracks_2000_2002.sql
(dbt-env) ubuntu@ip-172-31-34-93:~/music_dbt_exam/models/analytics$ touch q02_tracks_2000_2002.sql
(dbt-env) ubuntu@ip-172-31-34-93:~/music_dbt_exam/models/analytics$ nano q02_tracks_2000_2002.sql
(dbt-env) ubuntu@ip-172-31-34-93:~/music_dbt_exam/models/analytics$ cat q02_tracks_2000_2002.sql
select distinct t.track_name,
       a.album_title,
       a.prod_year
  from {{ref('dim_track')}} t
  join {{ref('dim_album')}} a
    on a.album_id = t.album_id
 where a.prod_year in (2000, 2002)

-- QUESTION 03 : q03_tracks_rock_jazz.sql
(dbt-env) ubuntu@ip-172-31-34-93:~/music_dbt_exam/models/analytics$ touch q03_tracks_rock_jazz.sql
(dbt-env) ubuntu@ip-172-31-34-93:~/music_dbt_exam/models/analytics$ nano q03_tracks_rock_jazz.sql
(dbt-env) ubuntu@ip-172-31-34-93:~/music_dbt_exam/models/analytics$ cat q03_tracks_rock_jazz.sql
select distinct t.track_name, 
       t.composer,
       g.genre_name
  from {{ref('dim_track')}} t
  join {{ref('dim_genre')}} g
    on g.genre_id = t.genre_id
 where upper(g.genre_name) in ('ROCK', 'JAZZ') 

-- QUESTION 04 : q04_top10_albums_longs.sql
(dbt-env) ubuntu@ip-172-31-34-93:~/music_dbt_exam/models/analytics$ touch q04_top10_albums_longs.sql
(dbt-env) ubuntu@ip-172-31-34-93:~/music_dbt_exam/models/analytics$ nano q04_top10_albums_longs.sql
(dbt-env) ubuntu@ip-172-31-34-93:~/music_dbt_exam/models/analytics$ cat q04_top10_albums_longs.sql
select a.album_title,
       sum(f.milliseconds) as total_duration
  from {{ref('fac_track_playlist')}} f 
  join {{ref('dim_track')}} t
    on t.track_id = f.track_id
  join {{ref('dim_album')}} a
    on t.album_id = a.album_id
group by a.album_title
order by total_duration desc
limit 10

-- QUESTION 05 : q05_albums_par_artiste.sql
(dbt-env) ubuntu@ip-172-31-34-93:~/music_dbt_exam/models/analytics$ touch q05_albums_par_artiste.sql
(dbt-env) ubuntu@ip-172-31-34-93:~/music_dbt_exam/models/analytics$ nano q05_albums_par_artiste.sql
(dbt-env) ubuntu@ip-172-31-34-93:~/music_dbt_exam/models/analytics$ cat q05_albums_par_artiste.sql
select ar.artist_name,
       count(distinct al.album_id) as nb_albums
  from {{ref('dim_track')}} t
  join {{ref('dim_album')}} al  
    on al.album_id = t.album_id
  join {{ref('dim_artist')}} ar  
    on ar.artist_id = al.artist_id
group by ar.artist_name

-- QUESTION 06 : q06_tracks_par_artiste.sql
(dbt-env) ubuntu@ip-172-31-34-93:~/music_dbt_exam/models/analytics$ touch q06_tracks_par_artiste.sql
(dbt-env) ubuntu@ip-172-31-34-93:~/music_dbt_exam/models/analytics$ nano q06_tracks_par_artiste.sql
(dbt-env) ubuntu@ip-172-31-34-93:~/music_dbt_exam/models/analytics$ cat q06_tracks_par_artiste.sql
select ar.artist_name,
       count(distinct t.track_id) as nb_tracks
  from {{ref('dim_track')}} t
  join {{ref('dim_album')}} al
    on al.album_id = t.album_id
  join {{ref('dim_artist')}} ar
    on ar.artist_id = al.artist_id 
group by ar.artist_name

-- QUESTION 07 : q07_genre_plus_ecoutes_2000.sql
(dbt-env) ubuntu@ip-172-31-34-93:~/music_dbt_exam/models/analytics$ touch q07_genre_plus_ecoutes_2000.sql
(dbt-env) ubuntu@ip-172-31-34-93:~/music_dbt_exam/models/analytics$ nano q07_genre_plus_ecoutes_2000.sql
(dbt-env) ubuntu@ip-172-31-34-93:~/music_dbt_exam/models/analytics$ cat q07_genre_plus_ecoutes_2000.sql
select g.genre_name,
       sum(f.milliseconds) as total_duration
  from {{ref('fac_track_playlist')}} f 
  join {{ref('dim_track')}} t
    on t.track_id = f.track_id
  join {{ref('dim_genre')}} g
    on g.genre_id = t.genre_id
  join {{ref('dim_album')}} a
    on a.album_id = t.album_id
 where a.prod_year between 2000 and 2009
group by g.genre_name
order by total_duration desc
limit 1

-- QUESTION 08 : q08_playlists_tracks_sup_a_4min.sql
(dbt-env) ubuntu@ip-172-31-34-93:~/music_dbt_exam/models/analytics$ touch q08_playlists_tracks_sup_a_4min.sql
(dbt-env) ubuntu@ip-172-31-34-93:~/music_dbt_exam/models/analytics$ nano q08_playlists_tracks_sup_a_4min.sql
(dbt-env) ubuntu@ip-172-31-34-93:~/music_dbt_exam/models/analytics$ cat q08_playlists_tracks_sup_a_4min.sql
select distinct p.playlist_name
  from {{ref('fac_track_playlist')}} f
  join {{ref('dim_playlist')}} p
    on p.playlist_id = f.playlist_id
 where f.milliseconds > 240000

-- QUESTION 09 : q09_rock_tracks_france.sql
(dbt-env) ubuntu@ip-172-31-34-93:~/music_dbt_exam/models/analytics$ touch q09_rock_tracks_france.sql
(dbt-env) ubuntu@ip-172-31-34-93:~/music_dbt_exam/models/analytics$ nano q09_rock_tracks_france.sql
(dbt-env) ubuntu@ip-172-31-34-93:~/music_dbt_exam/models/analytics$ cat q09_rock_tracks_france.sql
select distinct t.track_name,
       ar.artist_name
  from {{ref('dim_track')}} t
  join {{ref('dim_genre')}} g 
    on g.genre_id = t.genre_id
  join {{ref('dim_album')}} al 
    on al.album_id = t.album_id
  join {{ref('dim_artist')}} ar 
    on ar.artist_id = al.album_id
 where upper(g.genre_name) = 'ROCK'
   and upper(ar.country) = 'FRANCE'

-- QUESTION 10 : q10_taille_moy_track_par_genre.sql
(dbt-env) ubuntu@ip-172-31-34-93:~/music_dbt_exam/models/analytics$ touch q10_taille_moy_track_par_genre.sql
(dbt-env) ubuntu@ip-172-31-34-93:~/music_dbt_exam/models/analytics$ nano q10_taille_moy_track_par_genre.sql
(dbt-env) ubuntu@ip-172-31-34-93:~/music_dbt_exam/models/analytics$ cat q10_taille_moy_track_par_genre.sql
select g.genre_name,
       avg(f.bytes) as avg_bytes
  from {{ref('fac_track_playlist')}} f
  join {{ref('dim_track')}} t
    on t.track_id = f.track_id
  join {{ref('dim_genre')}} g
    on g.genre_id = t.genre_id
group by g.genre_namel

-- QUESTION 11 : q11_playlists_artistes_avant_1990.sql
(dbt-env) ubuntu@ip-172-31-34-93:~/music_dbt_exam/models/analytics$ touch q11_playlists_artistes_avant_1990.sql
(dbt-env) ubuntu@ip-172-31-34-93:~/music_dbt_exam/models/analytics$ nano q11_playlists_artistes_avant_1990.sql
(dbt-env) ubuntu@ip-172-31-34-93:~/music_dbt_exam/models/analytics$ cat q11_playlists_artistes_avant_1990.sql
select distinct p.playlist_name
  from {{ref('fac_track_playlist')}} f
  join {{ref('dim_track')}} t
    on t.track_id = f.track_id
  join {{ref('dim_album')}} al
    on al.album_id = t.album_id
  join {{ref('dim_artist')}} ar
    on ar.artist_id = al.artist_id
  join {{ref('dim_playlist')}} p
    on p.playlist_id = f.playlist_id
 where ar.birthyear < 1990 

(dbt-env) ubuntu@ip-172-31-34-93:~/music_dbt_exam$ tree
.
├── README.md
├── analyses
├── dbt_project.yml
├── logs
│   └── dbt.log
├── macros
├── models
│   ├── analytics
│   │   ├── q01_albums_multi_cd.sql
│   │   ├── q02_tracks_2000_2002.sql
│   │   ├── q03_tracks_rock_jazz.sql
│   │   ├── q04_top10_albums_longs.sql
│   │   ├── q05_albums_par_artiste.sql
│   │   ├── q06_tracks_par_artiste.sql
│   │   ├── q07_genre_plus_ecoutes_2000.sql
│   │   ├── q08_playlists_tracks_sup_a_4min.sql
│   │   ├── q09_rock_tracks_france.sql
│   │   ├── q10_taille_moy_track_par_genre.sql
│   │   └── q11_playlists_artistes_avant_1990.sql
│   ├── marts
│   │   ├── dimensions
│   │   │   ├── dim_album.sql
│   │   │   ├── dim_artist.sql
│   │   │   ├── dim_genre.sql
│   │   │   ├── dim_mediatype.sql
│   │   │   ├── dim_playlist.sql
│   │   │   └── dim_track.sql
│   │   └── facts
│   │       └── fac_track_playlist.sql
│   └── sources
│       └── schema.yml
├── seeds
├── snapshots
└── tests

13 directories, 22 files

-- Exécution complète du modèle music_dbt_exam
(dbt-env) ubuntu@ip-172-31-34-93:~/music_dbt_exam$ dbt run
14:19:13  Running with dbt=1.11.8
14:19:14  Registered adapter: snowflake=1.11.4
14:19:16  Found 18 models, 7 sources, 523 macros
14:19:16  
14:19:16  Concurrency: 4 threads (target='dev')
14:19:16  
14:19:17  1 of 18 START sql table model STAR_SCHEMA.dim_artist ........................... [RUN]
14:19:17  2 of 18 START sql table model STAR_SCHEMA.dim_genre ............................ [RUN]
14:19:17  3 of 18 START sql table model STAR_SCHEMA.dim_mediatype ........................ [RUN]
14:19:17  4 of 18 START sql table model STAR_SCHEMA.dim_playlist ......................... [RUN]
14:19:19  3 of 18 OK created sql table model STAR_SCHEMA.dim_mediatype ................... [SUCCESS 5 in 2.19s]
14:19:19  1 of 18 OK created sql table model STAR_SCHEMA.dim_artist ...................... [SUCCESS 275 in 2.20s]
14:19:19  5 of 18 START sql table model STAR_SCHEMA.dim_album ............................ [RUN]
14:19:19  2 of 18 OK created sql table model STAR_SCHEMA.dim_genre ....................... [SUCCESS 25 in 2.25s]
14:19:20  4 of 18 OK created sql table model STAR_SCHEMA.dim_playlist .................... [SUCCESS 18 in 2.45s]
14:19:21  5 of 18 OK created sql table model STAR_SCHEMA.dim_album ....................... [SUCCESS 347 in 1.07s]
14:19:21  6 of 18 START sql table model STAR_SCHEMA.dim_track ............................ [RUN]
14:19:21  7 of 18 START sql view model STAR_SCHEMA.q01_albums_multi_cd ................... [RUN]
14:19:21  7 of 18 OK created sql view model STAR_SCHEMA.q01_albums_multi_cd .............. [SUCCESS 1 in 0.87s]
14:19:22  6 of 18 OK created sql table model STAR_SCHEMA.dim_track ....................... [SUCCESS 3503 in 1.36s]
14:19:22  8 of 18 START sql table model STAR_SCHEMA.fac_track_playlist ................... [RUN]
14:19:22  9 of 18 START sql view model STAR_SCHEMA.q02_tracks_2000_2002 .................. [RUN]
14:19:22  10 of 18 START sql view model STAR_SCHEMA.q03_tracks_rock_jazz ................. [RUN]
14:19:22  11 of 18 START sql view model STAR_SCHEMA.q05_albums_par_artiste ............... [RUN]
14:19:22  10 of 18 OK created sql view model STAR_SCHEMA.q03_tracks_rock_jazz ............ [SUCCESS 1 in 0.37s]
14:19:22  12 of 18 START sql view model STAR_SCHEMA.q06_tracks_par_artiste ............... [RUN]
14:19:22  11 of 18 OK created sql view model STAR_SCHEMA.q05_albums_par_artiste .......... [SUCCESS 1 in 0.45s]
14:19:22  9 of 18 OK created sql view model STAR_SCHEMA.q02_tracks_2000_2002 ............. [SUCCESS 1 in 0.46s]
14:19:22  13 of 18 START sql view model STAR_SCHEMA.q09_rock_tracks_france ............... [RUN]
14:19:23  12 of 18 OK created sql view model STAR_SCHEMA.q06_tracks_par_artiste .......... [SUCCESS 1 in 0.27s]
14:19:23  13 of 18 OK created sql view model STAR_SCHEMA.q09_rock_tracks_france .......... [SUCCESS 1 in 0.48s]
14:19:23  8 of 18 OK created sql table model STAR_SCHEMA.fac_track_playlist .............. [SUCCESS 8715 in 1.46s]
14:19:23  14 of 18 START sql view model STAR_SCHEMA.q04_top10_albums_longs ............... [RUN]
14:19:23  15 of 18 START sql view model STAR_SCHEMA.q07_genre_plus_ecoutes_2000 .......... [RUN]
14:19:23  16 of 18 START sql view model STAR_SCHEMA.q08_playlists_tracks_sup_a_4min ...... [RUN]
14:19:23  17 of 18 START sql view model STAR_SCHEMA.q10_taille_moy_track_par_genre ....... [RUN]
14:19:24  16 of 18 OK created sql view model STAR_SCHEMA.q08_playlists_tracks_sup_a_4min . [SUCCESS 1 in 0.33s]
14:19:24  18 of 18 START sql view model STAR_SCHEMA.q11_playlists_artistes_avant_1990 .... [RUN]
14:19:24  14 of 18 OK created sql view model STAR_SCHEMA.q04_top10_albums_longs .......... [SUCCESS 1 in 0.37s]
14:19:24  15 of 18 OK created sql view model STAR_SCHEMA.q07_genre_plus_ecoutes_2000 ..... [SUCCESS 1 in 0.42s]
14:19:24  17 of 18 OK created sql view model STAR_SCHEMA.q10_taille_moy_track_par_genre .. [SUCCESS 1 in 0.45s]
14:19:24  18 of 18 OK created sql view model STAR_SCHEMA.q11_playlists_artistes_avant_1990  [SUCCESS 1 in 0.32s]
14:19:24  
14:19:24  Finished running 7 table models, 11 view models in 0 hours 0 minutes and 8.83 seconds (8.83s).
14:19:24  
14:19:25  Completed successfully
14:19:25  
14:19:25  Done. PASS=18 WARN=0 ERROR=0 SKIP=0 NO-OP=0 TOTAL=18

Le dossier music_dbt_exam est compressé dans exam_datawarehouse_dbt_AKLI
