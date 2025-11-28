/*==============================================================*/
/* DBMS name:      Microsoft SQL Server 2016                    */
/* Created on:     19.7.2024. 16:32:22                          */
/*==============================================================*/


if exists (select 1
   from sys.sysreferences r join sys.sysobjects o on (o.id = r.constid and o.type = 'F')
   where r.fkeyid = object_id('"Adresni podaci"') and o.name = 'FK_ADRESNI _KOD DRUGO_POSLOVNI')
alter table "Adresni podaci"
   drop constraint "FK_ADRESNI _KOD DRUGO_POSLOVNI"
go

if exists (select 1
   from sys.sysreferences r join sys.sysobjects o on (o.id = r.constid and o.type = 'F')
   where r.fkeyid = object_id('"Adresni podaci"') and o.name = 'FK_ADRESNI _KONTAKT P_REGISTAR')
alter table "Adresni podaci"
   drop constraint "FK_ADRESNI _KONTAKT P_REGISTAR"
go

if exists (select 1
   from sys.sysreferences r join sys.sysobjects o on (o.id = r.constid and o.type = 'F')
   where r.fkeyid = object_id('"Adresni podaci"') and o.name = 'FK_ADRESNI _MJESTO AD_NASELJEN')
alter table "Adresni podaci"
   drop constraint "FK_ADRESNI _MJESTO AD_NASELJEN"
go

if exists (select 1
   from sys.sysreferences r join sys.sysobjects o on (o.id = r.constid and o.type = 'F')
   where r.fkeyid = object_id('Atribut') and o.name = 'FK_ATRIBUT_RESURSI P_POSLOVNI')
alter table Atribut
   drop constraint "FK_ATRIBUT_RESURSI P_POSLOVNI"
go

if exists (select 1
   from sys.sysreferences r join sys.sysobjects o on (o.id = r.constid and o.type = 'F')
   where r.fkeyid = object_id('"Backup datoteka"') and o.name = 'FK_BACKUP D_FAJLOVI G_BACKUP Z')
alter table "Backup datoteka"
   drop constraint "FK_BACKUP D_FAJLOVI G_BACKUP Z"
go

if exists (select 1
   from sys.sysreferences r join sys.sysobjects o on (o.id = r.constid and o.type = 'F')
   where r.fkeyid = object_id('"Backup datoteka"') and o.name = 'FK_BACKUP D_LOKACIJA _LOKACIJA')
alter table "Backup datoteka"
   drop constraint "FK_BACKUP D_LOKACIJA _LOKACIJA"
go

if exists (select 1
   from sys.sysreferences r join sys.sysobjects o on (o.id = r.constid and o.type = 'F')
   where r.fkeyid = object_id('"Backup zadatak"') and o.name = 'FK_BACKUP Z_STANJE BA_STATUS B')
alter table "Backup zadatak"
   drop constraint "FK_BACKUP Z_STANJE BA_STATUS B"
go

if exists (select 1
   from sys.sysreferences r join sys.sysobjects o on (o.id = r.constid and o.type = 'F')
   where r.fkeyid = object_id('"Backup zadatak"') and o.name = 'FK_BACKUP Z_TIPIZACIJ_TIP BACK')
alter table "Backup zadatak"
   drop constraint "FK_BACKUP Z_TIPIZACIJ_TIP BACK"
go

if exists (select 1
   from sys.sysreferences r join sys.sysobjects o on (o.id = r.constid and o.type = 'F')
   where r.fkeyid = object_id('"Backup zadatak"') and o.name = 'FK_BACKUP Z_ZADACI U _RASPORED')
alter table "Backup zadatak"
   drop constraint "FK_BACKUP Z_ZADACI U _RASPORED"
go

if exists (select 1
   from sys.sysreferences r join sys.sysobjects o on (o.id = r.constid and o.type = 'F')
   where r.fkeyid = object_id('Drava') and o.name = 'FK_DRAVA_AKTUELNI _NASELJEN')
alter table Drava
   drop constraint "FK_DRAVA_AKTUELNI _NASELJEN"
go

if exists (select 1
   from sys.sysreferences r join sys.sysobjects o on (o.id = r.constid and o.type = 'F')
   where r.fkeyid = object_id('Drava') and o.name = 'FK_DRAVA_TEKUCE UR_DRAVNO')
alter table Drava
   drop constraint "FK_DRAVA_TEKUCE UR_DRAVNO"
go

if exists (select 1
   from sys.sysreferences r join sys.sysobjects o on (o.id = r.constid and o.type = 'F')
   where r.fkeyid = object_id('Dravljanstvo') and o.name = 'FK_DRAVLJA_DRAVLJAN_REGISTAR')
alter table Dravljanstvo
   drop constraint FK_DRAVLJA_DRAVLJAN_REGISTAR
go

if exists (select 1
   from sys.sysreferences r join sys.sysobjects o on (o.id = r.constid and o.type = 'F')
   where r.fkeyid = object_id('Dravljanstvo') and o.name = 'FK_DRAVLJA_DRAVLJAN_DRAVA')
alter table Dravljanstvo
   drop constraint FK_DRAVLJA_DRAVLJAN_DRAVA
go

if exists (select 1
   from sys.sysreferences r join sys.sysobjects o on (o.id = r.constid and o.type = 'F')
   where r.fkeyid = object_id('"Evidencija dogadjaja"') and o.name = 'FK_EVIDENCI_IZVRŠENA _KORISNIC')
alter table "Evidencija dogadjaja"
   drop constraint "FK_EVIDENCI_IZVRŠENA _KORISNIC"
go

if exists (select 1
   from sys.sysreferences r join sys.sysobjects o on (o.id = r.constid and o.type = 'F')
   where r.fkeyid = object_id('"Evidencija dogadjaja"') and o.name = 'FK_EVIDENCI_TIPIZACIJ_TIP DOGA')
alter table "Evidencija dogadjaja"
   drop constraint "FK_EVIDENCI_TIPIZACIJ_TIP DOGA"
go

if exists (select 1
   from sys.sysreferences r join sys.sysobjects o on (o.id = r.constid and o.type = 'F')
   where r.fkeyid = object_id('"Evidencija gresaka"') and o.name = 'FK_EVIDENCI_PRIJAVLJE_KORISNIC')
alter table "Evidencija gresaka"
   drop constraint FK_EVIDENCI_PRIJAVLJE_KORISNIC
go

if exists (select 1
   from sys.sysreferences r join sys.sysobjects o on (o.id = r.constid and o.type = 'F')
   where r.fkeyid = object_id('"Evidencija pristupa"') and o.name = 'FK_EVIDENCI_KORISNIK _KORISNIC')
alter table "Evidencija pristupa"
   drop constraint "FK_EVIDENCI_KORISNIK _KORISNIC"
go

if exists (select 1
   from sys.sysreferences r join sys.sysobjects o on (o.id = r.constid and o.type = 'F')
   where r.fkeyid = object_id('"Glavni grad"') and o.name = 'FK_GLAVNI G_GLAVNI GR_DRAVA')
alter table "Glavni grad"
   drop constraint "FK_GLAVNI G_GLAVNI GR_DRAVA"
go

if exists (select 1
   from sys.sysreferences r join sys.sysobjects o on (o.id = r.constid and o.type = 'F')
   where r.fkeyid = object_id('"Glavni grad"') and o.name = 'FK_GLAVNI G_GLAVNI GR_NASELJEN')
alter table "Glavni grad"
   drop constraint "FK_GLAVNI G_GLAVNI GR_NASELJEN"
go

if exists (select 1
   from sys.sysreferences r join sys.sysobjects o on (o.id = r.constid and o.type = 'F')
   where r.fkeyid = object_id('"Istorija uredenja"') and o.name = 'FK_ISTORIJA_KROZ ISTO_DRAVA')
alter table "Istorija uredenja"
   drop constraint "FK_ISTORIJA_KROZ ISTO_DRAVA"
go

if exists (select 1
   from sys.sysreferences r join sys.sysobjects o on (o.id = r.constid and o.type = 'F')
   where r.fkeyid = object_id('"Istorija uredenja"') and o.name = 'FK_ISTORIJA_UREĞENJE _DRAVNO')
alter table "Istorija uredenja"
   drop constraint "FK_ISTORIJA_UREĞENJE _DRAVNO"
go

if exists (select 1
   from sys.sysreferences r join sys.sysobjects o on (o.id = r.constid and o.type = 'F')
   where r.fkeyid = object_id('"Izabrani tipovi organizacione jedinice"') and o.name = 'FK_IZABRANI_IZABRANA _TIP ORGA')
alter table "Izabrani tipovi organizacione jedinice"
   drop constraint "FK_IZABRANI_IZABRANA _TIP ORGA"
go

if exists (select 1
   from sys.sysreferences r join sys.sysobjects o on (o.id = r.constid and o.type = 'F')
   where r.fkeyid = object_id('"Izabrani tipovi organizacione jedinice"') and o.name = 'FK_IZABRANI_IZBOR TIP_POSLOVNI')
alter table "Izabrani tipovi organizacione jedinice"
   drop constraint "FK_IZABRANI_IZBOR TIP_POSLOVNI"
go

if exists (select 1
   from sys.sysreferences r join sys.sysobjects o on (o.id = r.constid and o.type = 'F')
   where r.fkeyid = object_id('Izvještaj') and o.name = 'FK_IZVJEŠTA_KREIRA IZ_REGISTAR')
alter table Izvještaj
   drop constraint "FK_IZVJEŠTA_KREIRA IZ_REGISTAR"
go

if exists (select 1
   from sys.sysreferences r join sys.sysobjects o on (o.id = r.constid and o.type = 'F')
   where r.fkeyid = object_id('Izvještaj') and o.name = 'FK_IZVJEŠTA_TIPIZACIJ_TIP IZVJ')
alter table Izvještaj
   drop constraint "FK_IZVJEŠTA_TIPIZACIJ_TIP IZVJ"
go

if exists (select 1
   from sys.sysreferences r join sys.sysobjects o on (o.id = r.constid and o.type = 'F')
   where r.fkeyid = object_id('"Izvoz izvještaja"') and o.name = 'FK_IZVOZ IZ_EKSPORTOV_IZVJEŠTA')
alter table "Izvoz izvještaja"
   drop constraint "FK_IZVOZ IZ_EKSPORTOV_IZVJEŠTA"
go

if exists (select 1
   from sys.sysreferences r join sys.sysobjects o on (o.id = r.constid and o.type = 'F')
   where r.fkeyid = object_id('"Katalog radnih mjesta"') and o.name = 'FK_KATALOG _IMA RADNA_POSLOVNI')
alter table "Katalog radnih mjesta"
   drop constraint "FK_KATALOG _IMA RADNA_POSLOVNI"
go

if exists (select 1
   from sys.sysreferences r join sys.sysobjects o on (o.id = r.constid and o.type = 'F')
   where r.fkeyid = object_id('"Katalog zanimanja"') and o.name = 'FK_KATALOG _REGISTROV_DRAVA')
alter table "Katalog zanimanja"
   drop constraint "FK_KATALOG _REGISTROV_DRAVA"
go

if exists (select 1
   from sys.sysreferences r join sys.sysobjects o on (o.id = r.constid and o.type = 'F')
   where r.fkeyid = object_id('"Katalog zvanja"') and o.name = 'FK_KATALOG _KATALOG Z_DRAVA')
alter table "Katalog zvanja"
   drop constraint "FK_KATALOG _KATALOG Z_DRAVA"
go

if exists (select 1
   from sys.sysreferences r join sys.sysobjects o on (o.id = r.constid and o.type = 'F')
   where r.fkeyid = object_id('"Korisnicki nalog"') and o.name = 'FK_KORISNIC_NALOG ZAP_REGISTAR')
alter table "Korisnicki nalog"
   drop constraint "FK_KORISNIC_NALOG ZAP_REGISTAR"
go

if exists (select 1
   from sys.sysreferences r join sys.sysobjects o on (o.id = r.constid and o.type = 'F')
   where r.fkeyid = object_id('"Korisnicki nalog"') and o.name = 'FK_KORISNIC_REGISTROV_POSLOVNI')
alter table "Korisnicki nalog"
   drop constraint FK_KORISNIC_REGISTROV_POSLOVNI
go

if exists (select 1
   from sys.sysreferences r join sys.sysobjects o on (o.id = r.constid and o.type = 'F')
   where r.fkeyid = object_id('Lijek') and o.name = 'FK_LIJEK_OBLIK LIJ_OBLIK LI')
alter table Lijek
   drop constraint "FK_LIJEK_OBLIK LIJ_OBLIK LI"
go

if exists (select 1
   from sys.sysreferences r join sys.sysobjects o on (o.id = r.constid and o.type = 'F')
   where r.fkeyid = object_id('Lijek') and o.name = 'FK_LIJEK_TIPIZACIJ_TIP LIJE')
alter table Lijek
   drop constraint "FK_LIJEK_TIPIZACIJ_TIP LIJE"
go

if exists (select 1
   from sys.sysreferences r join sys.sysobjects o on (o.id = r.constid and o.type = 'F')
   where r.fkeyid = object_id('"Lijek na receptu"') and o.name = 'FK_LIJEK NA_LIJEK IMA_LIJEK')
alter table "Lijek na receptu"
   drop constraint "FK_LIJEK NA_LIJEK IMA_LIJEK"
go

if exists (select 1
   from sys.sysreferences r join sys.sysobjects o on (o.id = r.constid and o.type = 'F')
   where r.fkeyid = object_id('"Lijek na receptu"') and o.name = 'FK_LIJEK NA_RECEPT ZA_RECEPT')
alter table "Lijek na receptu"
   drop constraint "FK_LIJEK NA_RECEPT ZA_RECEPT"
go

if exists (select 1
   from sys.sysreferences r join sys.sysobjects o on (o.id = r.constid and o.type = 'F')
   where r.fkeyid = object_id('"Lijek poslovnog saradnika"') and o.name = 'FK_LIJEK PO_LIJEK PRI_LIJEK')
alter table "Lijek poslovnog saradnika"
   drop constraint "FK_LIJEK PO_LIJEK PRI_LIJEK"
go

if exists (select 1
   from sys.sysreferences r join sys.sysobjects o on (o.id = r.constid and o.type = 'F')
   where r.fkeyid = object_id('"Lijek poslovnog saradnika"') and o.name = 'FK_LIJEK PO_POSLOVNI _POSLOVNI')
alter table "Lijek poslovnog saradnika"
   drop constraint "FK_LIJEK PO_POSLOVNI _POSLOVNI"
go

if exists (select 1
   from sys.sysreferences r join sys.sysobjects o on (o.id = r.constid and o.type = 'F')
   where r.fkeyid = object_id('"Lijek u centralnom skladištu"') and o.name = 'FK_LIJEK U _CENTRALNO_ORGANIZA')
alter table "Lijek u centralnom skladištu"
   drop constraint "FK_LIJEK U _CENTRALNO_ORGANIZA"
go

if exists (select 1
   from sys.sysreferences r join sys.sysobjects o on (o.id = r.constid and o.type = 'F')
   where r.fkeyid = object_id('"Lijek u centralnom skladištu"') and o.name = 'FK_LIJEK U _LIJEK PRI_LIJEK2')
alter table "Lijek u centralnom skladištu"
   drop constraint "FK_LIJEK U _LIJEK PRI_LIJEK2"
go

if exists (select 1
   from sys.sysreferences r join sys.sysobjects o on (o.id = r.constid and o.type = 'F')
   where r.fkeyid = object_id('"Lijek u poslovnici"') and o.name = 'FK_LIJEK U _LIJEK PRI_LIJEK')
alter table "Lijek u poslovnici"
   drop constraint "FK_LIJEK U _LIJEK PRI_LIJEK"
go

if exists (select 1
   from sys.sysreferences r join sys.sysobjects o on (o.id = r.constid and o.type = 'F')
   where r.fkeyid = object_id('"Lijek u poslovnici"') and o.name = 'FK_LIJEK U _POSLOVNIC_ORGANIZA')
alter table "Lijek u poslovnici"
   drop constraint "FK_LIJEK U _POSLOVNIC_ORGANIZA"
go

if exists (select 1
   from sys.sysreferences r join sys.sysobjects o on (o.id = r.constid and o.type = 'F')
   where r.fkeyid = object_id('"Lista zvanja"') and o.name = 'FK_LISTA ZV_LISTA ZVA_KATALOG')
alter table "Lista zvanja"
   drop constraint "FK_LISTA ZV_LISTA ZVA_KATALOG"
go

if exists (select 1
   from sys.sysreferences r join sys.sysobjects o on (o.id = r.constid and o.type = 'F')
   where r.fkeyid = object_id('"Lista zvanja"') and o.name = 'FK_LISTA ZV_OBUHVATA _ŠKOLSKA')
alter table "Lista zvanja"
   drop constraint "FK_LISTA ZV_OBUHVATA _ŠKOLSKA"
go

if exists (select 1
   from sys.sysreferences r join sys.sysobjects o on (o.id = r.constid and o.type = 'F')
   where r.fkeyid = object_id('"Mjesna zajednica"') and o.name = 'FK_MJESNA Z_IMA MJESN_OPŠTINA')
alter table "Mjesna zajednica"
   drop constraint "FK_MJESNA Z_IMA MJESN_OPŠTINA"
go

if exists (select 1
   from sys.sysreferences r join sys.sysobjects o on (o.id = r.constid and o.type = 'F')
   where r.fkeyid = object_id('"Mjesna zajednica"') and o.name = 'FK_MJESNA Z_SJEDIŠTE _NASELJEN')
alter table "Mjesna zajednica"
   drop constraint "FK_MJESNA Z_SJEDIŠTE _NASELJEN"
go

if exists (select 1
   from sys.sysreferences r join sys.sysobjects o on (o.id = r.constid and o.type = 'F')
   where r.fkeyid = object_id('"Mjesno pokrivanje naselja"') and o.name = 'FK_MJESNO P_MJESNA ZA_MJESNA Z')
alter table "Mjesno pokrivanje naselja"
   drop constraint "FK_MJESNO P_MJESNA ZA_MJESNA Z"
go

if exists (select 1
   from sys.sysreferences r join sys.sysobjects o on (o.id = r.constid and o.type = 'F')
   where r.fkeyid = object_id('"Mjesno pokrivanje naselja"') and o.name = 'FK_MJESNO P_PRIPADA M_NASELJEN')
alter table "Mjesno pokrivanje naselja"
   drop constraint "FK_MJESNO P_PRIPADA M_NASELJEN"
go

if exists (select 1
   from sys.sysreferences r join sys.sysobjects o on (o.id = r.constid and o.type = 'F')
   where r.fkeyid = object_id('Nabavka') and o.name = 'FK_NABAVKA_NARUDBA _UGOVOR')
alter table Nabavka
   drop constraint "FK_NABAVKA_NARUDBA _UGOVOR"
go

if exists (select 1
   from sys.sysreferences r join sys.sysobjects o on (o.id = r.constid and o.type = 'F')
   where r.fkeyid = object_id('Nabavka') and o.name = 'FK_NABAVKA_NARUCILAC_REGISTAR')
alter table Nabavka
   drop constraint FK_NABAVKA_NARUCILAC_REGISTAR
go

if exists (select 1
   from sys.sysreferences r join sys.sysobjects o on (o.id = r.constid and o.type = 'F')
   where r.fkeyid = object_id('Nabavka') and o.name = 'FK_NABAVKA_PREUZIMAL_REGISTAR')
alter table Nabavka
   drop constraint FK_NABAVKA_PREUZIMAL_REGISTAR
go

if exists (select 1
   from sys.sysreferences r join sys.sysobjects o on (o.id = r.constid and o.type = 'F')
   where r.fkeyid = object_id('Nabavka') and o.name = 'FK_NABAVKA_IMA STATU_STATUS N')
alter table Nabavka
   drop constraint "FK_NABAVKA_IMA STATU_STATUS N"
go

if exists (select 1
   from sys.sysreferences r join sys.sysobjects o on (o.id = r.constid and o.type = 'F')
   where r.fkeyid = object_id('"Nabavka lijeka"') and o.name = 'FK_NABAVKA _NABAVKA Z_ORGANIZA')
alter table "Nabavka lijeka"
   drop constraint "FK_NABAVKA _NABAVKA Z_ORGANIZA"
go

if exists (select 1
   from sys.sysreferences r join sys.sysobjects o on (o.id = r.constid and o.type = 'F')
   where r.fkeyid = object_id('"Nabavka lijeka"') and o.name = 'FK_NABAVKA _STATUS NA_STATUS N')
alter table "Nabavka lijeka"
   drop constraint "FK_NABAVKA _STATUS NA_STATUS N"
go

if exists (select 1
   from sys.sysreferences r join sys.sysobjects o on (o.id = r.constid and o.type = 'F')
   where r.fkeyid = object_id('"Nabavka lijeka"') and o.name = 'FK_NABAVKA _ZAPOSLENI_REGISTAR')
alter table "Nabavka lijeka"
   drop constraint "FK_NABAVKA _ZAPOSLENI_REGISTAR"
go

if exists (select 1
   from sys.sysreferences r join sys.sysobjects o on (o.id = r.constid and o.type = 'F')
   where r.fkeyid = object_id('Nadleznost') and o.name = 'FK_NADLEZNO_NADLEZNOS_SISTEMAT')
alter table Nadleznost
   drop constraint FK_NADLEZNO_NADLEZNOS_SISTEMAT
go

if exists (select 1
   from sys.sysreferences r join sys.sysobjects o on (o.id = r.constid and o.type = 'F')
   where r.fkeyid = object_id('Nadleznost') and o.name = 'FK_NADLEZNO_JE NADRED_KATALOG')
alter table Nadleznost
   drop constraint "FK_NADLEZNO_JE NADRED_KATALOG"
go

if exists (select 1
   from sys.sysreferences r join sys.sysobjects o on (o.id = r.constid and o.type = 'F')
   where r.fkeyid = object_id('Nadleznost') and o.name = 'FK_NADLEZNO_JE PODRED_KATALOG')
alter table Nadleznost
   drop constraint "FK_NADLEZNO_JE PODRED_KATALOG"
go

if exists (select 1
   from sys.sysreferences r join sys.sysobjects o on (o.id = r.constid and o.type = 'F')
   where r.fkeyid = object_id('"Naseljeno mjesto"') and o.name = 'FK_NASELJEN_SADRI NA_DRAVA')
alter table "Naseljeno mjesto"
   drop constraint "FK_NASELJEN_SADRI NA_DRAVA"
go

if exists (select 1
   from sys.sysreferences r join sys.sysobjects o on (o.id = r.constid and o.type = 'F')
   where r.fkeyid = object_id('"Obrazuju za"') and o.name = 'FK_OBRAZUJU_OBRAZUJU _POSLOVNI')
alter table "Obrazuju za"
   drop constraint "FK_OBRAZUJU_OBRAZUJU _POSLOVNI"
go

if exists (select 1
   from sys.sysreferences r join sys.sysobjects o on (o.id = r.constid and o.type = 'F')
   where r.fkeyid = object_id('"Obrazuju za"') and o.name = 'FK_OBRAZUJU_ŠKOLSKE S_ŠKOLSKA')
alter table "Obrazuju za"
   drop constraint "FK_OBRAZUJU_ŠKOLSKE S_ŠKOLSKA"
go

if exists (select 1
   from sys.sysreferences r join sys.sysobjects o on (o.id = r.constid and o.type = 'F')
   where r.fkeyid = object_id('"Obuhvata naselja"') and o.name = 'FK_OBUHVATA_OBUHVATA _REGION')
alter table "Obuhvata naselja"
   drop constraint "FK_OBUHVATA_OBUHVATA _REGION"
go

if exists (select 1
   from sys.sysreferences r join sys.sysobjects o on (o.id = r.constid and o.type = 'F')
   where r.fkeyid = object_id('"Obuhvata naselja"') and o.name = 'FK_OBUHVATA_PRIPADA R_NASELJEN')
alter table "Obuhvata naselja"
   drop constraint "FK_OBUHVATA_PRIPADA R_NASELJEN"
go

if exists (select 1
   from sys.sysreferences r join sys.sysobjects o on (o.id = r.constid and o.type = 'F')
   where r.fkeyid = object_id('"Obuhvata opštine"') and o.name = 'FK_OBUHVATA_OPŠTINA O_OPŠTINA')
alter table "Obuhvata opštine"
   drop constraint "FK_OBUHVATA_OPŠTINA O_OPŠTINA"
go

if exists (select 1
   from sys.sysreferences r join sys.sysobjects o on (o.id = r.constid and o.type = 'F')
   where r.fkeyid = object_id('"Obuhvata opštine"') and o.name = 'FK_OBUHVATA_OBUHVATA _NASELJEN2')
alter table "Obuhvata opštine"
   drop constraint "FK_OBUHVATA_OBUHVATA _NASELJEN2"
go

if exists (select 1
   from sys.sysreferences r join sys.sysobjects o on (o.id = r.constid and o.type = 'F')
   where r.fkeyid = object_id('Opština') and o.name = 'FK_OPŠTINA_LOKALNA S_DRAVA')
alter table Opština
   drop constraint "FK_OPŠTINA_LOKALNA S_DRAVA"
go

if exists (select 1
   from sys.sysreferences r join sys.sysobjects o on (o.id = r.constid and o.type = 'F')
   where r.fkeyid = object_id('Opština') and o.name = 'FK_OPŠTINA_SJEDIŠTE _NASELJEN')
alter table Opština
   drop constraint "FK_OPŠTINA_SJEDIŠTE _NASELJEN"
go

if exists (select 1
   from sys.sysreferences r join sys.sysobjects o on (o.id = r.constid and o.type = 'F')
   where r.fkeyid = object_id('"Organizacija potrosnih resursa"') and o.name = 'FK_ORGANIZA_ORGANIZAC_ORGANIZA')
alter table "Organizacija potrosnih resursa"
   drop constraint FK_ORGANIZA_ORGANIZAC_ORGANIZA
go

if exists (select 1
   from sys.sysreferences r join sys.sysobjects o on (o.id = r.constid and o.type = 'F')
   where r.fkeyid = object_id('"Organizacija potrosnih resursa"') and o.name = 'FK_ORGANIZA_RESURS PR_POTROŠNI')
alter table "Organizacija potrosnih resursa"
   drop constraint "FK_ORGANIZA_RESURS PR_POTROŠNI"
go

if exists (select 1
   from sys.sysreferences r join sys.sysobjects o on (o.id = r.constid and o.type = 'F')
   where r.fkeyid = object_id('"Organizacija trajnih resursa"') and o.name = 'FK_ORGANIZA_ORGANIZAC_ORGANIZA2')
alter table "Organizacija trajnih resursa"
   drop constraint FK_ORGANIZA_ORGANIZAC_ORGANIZA2
go

if exists (select 1
   from sys.sysreferences r join sys.sysobjects o on (o.id = r.constid and o.type = 'F')
   where r.fkeyid = object_id('"Organizacija trajnih resursa"') and o.name = 'FK_ORGANIZA_RESURS PR_TRAJNI M')
alter table "Organizacija trajnih resursa"
   drop constraint "FK_ORGANIZA_RESURS PR_TRAJNI M"
go

if exists (select 1
   from sys.sysreferences r join sys.sysobjects o on (o.id = r.constid and o.type = 'F')
   where r.fkeyid = object_id('"Organizaciona jedinica"') and o.name = 'FK_ORGANIZA_SJEDIŠTE _NASELJEN')
alter table "Organizaciona jedinica"
   drop constraint "FK_ORGANIZA_SJEDIŠTE _NASELJEN"
go

if exists (select 1
   from sys.sysreferences r join sys.sysobjects o on (o.id = r.constid and o.type = 'F')
   where r.fkeyid = object_id('"Organizaciona jedinica"') and o.name = 'FK_ORGANIZA_TIPIZACIJ_IZABRANI')
alter table "Organizaciona jedinica"
   drop constraint FK_ORGANIZA_TIPIZACIJ_IZABRANI
go

if exists (select 1
   from sys.sysreferences r join sys.sysobjects o on (o.id = r.constid and o.type = 'F')
   where r.fkeyid = object_id('"Organizaciona jedinica"') and o.name = 'FK_ORGANIZA_UNUTRAŠNJ_POSLOVNI')
alter table "Organizaciona jedinica"
   drop constraint FK_ORGANIZA_UNUTRAŠNJ_POSLOVNI
go

if exists (select 1
   from sys.sysreferences r join sys.sysobjects o on (o.id = r.constid and o.type = 'F')
   where r.fkeyid = object_id('"Personalna restrikcija"') and o.name = 'FK_PERSONAL_PERSONALN_PRIPADA')
alter table "Personalna restrikcija"
   drop constraint FK_PERSONAL_PERSONALN_PRIPADA
go

if exists (select 1
   from sys.sysreferences r join sys.sysobjects o on (o.id = r.constid and o.type = 'F')
   where r.fkeyid = object_id('"Personalna restrikcija"') and o.name = 'FK_PERSONAL_PERSONALN_ATRIBUT')
alter table "Personalna restrikcija"
   drop constraint FK_PERSONAL_PERSONALN_ATRIBUT
go

if exists (select 1
   from sys.sysreferences r join sys.sysobjects o on (o.id = r.constid and o.type = 'F')
   where r.fkeyid = object_id('"Personalna restrikcija"') and o.name = 'FK_PERSONAL_PERSONALN_TABELA')
alter table "Personalna restrikcija"
   drop constraint FK_PERSONAL_PERSONALN_TABELA
go

if exists (select 1
   from sys.sysreferences r join sys.sysobjects o on (o.id = r.constid and o.type = 'F')
   where r.fkeyid = object_id('"Podaci o obrazovanju"') and o.name = 'FK_PODACI O_OBRAZOVNA_POSLOVNI')
alter table "Podaci o obrazovanju"
   drop constraint "FK_PODACI O_OBRAZOVNA_POSLOVNI"
go

if exists (select 1
   from sys.sysreferences r join sys.sysobjects o on (o.id = r.constid and o.type = 'F')
   where r.fkeyid = object_id('"Podaci o obrazovanju"') and o.name = 'FK_PODACI O_PODACI O _REGISTAR')
alter table "Podaci o obrazovanju"
   drop constraint "FK_PODACI O_PODACI O _REGISTAR"
go

if exists (select 1
   from sys.sysreferences r join sys.sysobjects o on (o.id = r.constid and o.type = 'F')
   where r.fkeyid = object_id('"Podaci o obrazovanju"') and o.name = 'FK_PODACI O_TIPIZACIJ_KATALOG')
alter table "Podaci o obrazovanju"
   drop constraint "FK_PODACI O_TIPIZACIJ_KATALOG"
go

if exists (select 1
   from sys.sysreferences r join sys.sysobjects o on (o.id = r.constid and o.type = 'F')
   where r.fkeyid = object_id('"Podaci o obrazovanju"') and o.name = 'FK_PODACI O_TIPIZACIJ_ŠKOLSKA')
alter table "Podaci o obrazovanju"
   drop constraint "FK_PODACI O_TIPIZACIJ_ŠKOLSKA"
go

if exists (select 1
   from sys.sysreferences r join sys.sysobjects o on (o.id = r.constid and o.type = 'F')
   where r.fkeyid = object_id('"Poslovni saradnik"') and o.name = 'FK_POSLOVNI_TIPIZACIJ_TIP POSL2')
alter table "Poslovni saradnik"
   drop constraint "FK_POSLOVNI_TIPIZACIJ_TIP POSL2"
go

if exists (select 1
   from sys.sysreferences r join sys.sysobjects o on (o.id = r.constid and o.type = 'F')
   where r.fkeyid = object_id('"Poslovni sistem"') and o.name = 'FK_POSLOVNI_DRAVA PO_DRAVA')
alter table "Poslovni sistem"
   drop constraint "FK_POSLOVNI_DRAVA PO_DRAVA"
go

if exists (select 1
   from sys.sysreferences r join sys.sysobjects o on (o.id = r.constid and o.type = 'F')
   where r.fkeyid = object_id('"Poslovni sistem"') and o.name = 'FK_POSLOVNI_PRAVNI SL_POSLOVNI')
alter table "Poslovni sistem"
   drop constraint "FK_POSLOVNI_PRAVNI SL_POSLOVNI"
go

if exists (select 1
   from sys.sysreferences r join sys.sysobjects o on (o.id = r.constid and o.type = 'F')
   where r.fkeyid = object_id('"Poslovni sistem"') and o.name = 'FK_POSLOVNI_SJEDIŠTE _NASELJEN')
alter table "Poslovni sistem"
   drop constraint "FK_POSLOVNI_SJEDIŠTE _NASELJEN"
go

if exists (select 1
   from sys.sysreferences r join sys.sysobjects o on (o.id = r.constid and o.type = 'F')
   where r.fkeyid = object_id('"Poslovni sistem"') and o.name = 'FK_POSLOVNI_TIPIZACIJ_TIP POSL')
alter table "Poslovni sistem"
   drop constraint "FK_POSLOVNI_TIPIZACIJ_TIP POSL"
go

if exists (select 1
   from sys.sysreferences r join sys.sysobjects o on (o.id = r.constid and o.type = 'F')
   where r.fkeyid = object_id('"Potrebna školska sprema"') and o.name = 'FK_POTREBNA_POTREBNA _ŠKOLSKA')
alter table "Potrebna školska sprema"
   drop constraint "FK_POTREBNA_POTREBNA _ŠKOLSKA"
go

if exists (select 1
   from sys.sysreferences r join sys.sysobjects o on (o.id = r.constid and o.type = 'F')
   where r.fkeyid = object_id('"Potrebna školska sprema"') and o.name = 'FK_POTREBNA_ŠKOLSKA S_KATALOG')
alter table "Potrebna školska sprema"
   drop constraint "FK_POTREBNA_ŠKOLSKA S_KATALOG"
go

if exists (select 1
   from sys.sysreferences r join sys.sysobjects o on (o.id = r.constid and o.type = 'F')
   where r.fkeyid = object_id('"Potrebne spreme"') and o.name = 'FK_POTREBNE_POTREBNE _ŠKOLSKA')
alter table "Potrebne spreme"
   drop constraint "FK_POTREBNE_POTREBNE _ŠKOLSKA"
go

if exists (select 1
   from sys.sysreferences r join sys.sysobjects o on (o.id = r.constid and o.type = 'F')
   where r.fkeyid = object_id('"Potrebne spreme"') and o.name = 'FK_POTREBNE_POTREBNE _KATALOG')
alter table "Potrebne spreme"
   drop constraint "FK_POTREBNE_POTREBNE _KATALOG"
go

if exists (select 1
   from sys.sysreferences r join sys.sysobjects o on (o.id = r.constid and o.type = 'F')
   where r.fkeyid = object_id('"Potrosnja resursa"') and o.name = 'FK_POTROSNJ_POTROSNJA_POTROŠNI')
alter table "Potrosnja resursa"
   drop constraint FK_POTROSNJ_POTROSNJA_POTROŠNI
go

if exists (select 1
   from sys.sysreferences r join sys.sysobjects o on (o.id = r.constid and o.type = 'F')
   where r.fkeyid = object_id('"Potrošni materijalni resurs"') and o.name = 'FK_POTROŠNI_NABAVLJEN_NABAVKA')
alter table "Potrošni materijalni resurs"
   drop constraint FK_POTROŠNI_NABAVLJEN_NABAVKA
go

if exists (select 1
   from sys.sysreferences r join sys.sysobjects o on (o.id = r.constid and o.type = 'F')
   where r.fkeyid = object_id('"Potrošni materijalni resurs"') and o.name = 'FK_POTROŠNI_RESURS PR_POSLOVNI')
alter table "Potrošni materijalni resurs"
   drop constraint "FK_POTROŠNI_RESURS PR_POSLOVNI"
go

if exists (select 1
   from sys.sysreferences r join sys.sysobjects o on (o.id = r.constid and o.type = 'F')
   where r.fkeyid = object_id('"Potrošni materijalni resurs"') and o.name = 'FK_POTROŠNI_TIPIZACIJ_TIP POTR')
alter table "Potrošni materijalni resurs"
   drop constraint "FK_POTROŠNI_TIPIZACIJ_TIP POTR"
go

if exists (select 1
   from sys.sysreferences r join sys.sysobjects o on (o.id = r.constid and o.type = 'F')
   where r.fkeyid = object_id('"Povezana sa"') and o.name = 'FK_POVEZANA_POVEZANA _TABELA')
alter table "Povezana sa"
   drop constraint "FK_POVEZANA_POVEZANA _TABELA"
go

if exists (select 1
   from sys.sysreferences r join sys.sysobjects o on (o.id = r.constid and o.type = 'F')
   where r.fkeyid = object_id('"Povezana sa"') and o.name = 'FK_POVEZANA_TABELA_TABELA')
alter table "Povezana sa"
   drop constraint FK_POVEZANA_TABELA_TABELA
go

if exists (select 1
   from sys.sysreferences r join sys.sysobjects o on (o.id = r.constid and o.type = 'F')
   where r.fkeyid = object_id('"Pravni nasljednik"') and o.name = 'FK_PRAVNI N_DRAVA PR_DRAVA')
alter table "Pravni nasljednik"
   drop constraint "FK_PRAVNI N_DRAVA PR_DRAVA"
go

if exists (select 1
   from sys.sysreferences r join sys.sysobjects o on (o.id = r.constid and o.type = 'F')
   where r.fkeyid = object_id('"Pravni nasljednik"') and o.name = 'FK_PRAVNI N_NASLJEĞEN_DRAVA')
alter table "Pravni nasljednik"
   drop constraint "FK_PRAVNI N_NASLJEĞEN_DRAVA"
go

if exists (select 1
   from sys.sysreferences r join sys.sysobjects o on (o.id = r.constid and o.type = 'F')
   where r.fkeyid = object_id('"Pravo na podsistem"') and o.name = 'FK_PRAVO NA_ROLA OBUH_ROLA')
alter table "Pravo na podsistem"
   drop constraint "FK_PRAVO NA_ROLA OBUH_ROLA"
go

if exists (select 1
   from sys.sysreferences r join sys.sysobjects o on (o.id = r.constid and o.type = 'F')
   where r.fkeyid = object_id('"Pravo na podsistem"') and o.name = 'FK_PRAVO NA_SISTEM PR_SISTEM I')
alter table "Pravo na podsistem"
   drop constraint "FK_PRAVO NA_SISTEM PR_SISTEM I"
go

if exists (select 1
   from sys.sysreferences r join sys.sysobjects o on (o.id = r.constid and o.type = 'F')
   where r.fkeyid = object_id('"Predefinisane role radnih mjesta"') and o.name = 'FK_PREDEFIN_PREDEFINI_KATALOG')
alter table "Predefinisane role radnih mjesta"
   drop constraint FK_PREDEFIN_PREDEFINI_KATALOG
go

if exists (select 1
   from sys.sysreferences r join sys.sysobjects o on (o.id = r.constid and o.type = 'F')
   where r.fkeyid = object_id('"Predefinisane role radnih mjesta"') and o.name = 'FK_PREDEFIN_ROLE ZA R_ROLA')
alter table "Predefinisane role radnih mjesta"
   drop constraint "FK_PREDEFIN_ROLE ZA R_ROLA"
go

if exists (select 1
   from sys.sysreferences r join sys.sysobjects o on (o.id = r.constid and o.type = 'F')
   where r.fkeyid = object_id('"Pripada roli"') and o.name = 'FK_PRIPADA _KO JE U G_ROLA')
alter table "Pripada roli"
   drop constraint "FK_PRIPADA _KO JE U G_ROLA"
go

if exists (select 1
   from sys.sysreferences r join sys.sysobjects o on (o.id = r.constid and o.type = 'F')
   where r.fkeyid = object_id('"Pripada roli"') and o.name = 'FK_PRIPADA _SVRSTAN U_KORISNIC')
alter table "Pripada roli"
   drop constraint "FK_PRIPADA _SVRSTAN U_KORISNIC"
go

if exists (select 1
   from sys.sysreferences r join sys.sysobjects o on (o.id = r.constid and o.type = 'F')
   where r.fkeyid = object_id('Prodaja') and o.name = 'FK_PRODAJA_IZVRSENA _METODA P')
alter table Prodaja
   drop constraint "FK_PRODAJA_IZVRSENA _METODA P"
go

if exists (select 1
   from sys.sysreferences r join sys.sysobjects o on (o.id = r.constid and o.type = 'F')
   where r.fkeyid = object_id('Prodaja') and o.name = 'FK_PRODAJA_PRODAJA P_POSLOVNI')
alter table Prodaja
   drop constraint "FK_PRODAJA_PRODAJA P_POSLOVNI"
go

if exists (select 1
   from sys.sysreferences r join sys.sysobjects o on (o.id = r.constid and o.type = 'F')
   where r.fkeyid = object_id('Prodaja') and o.name = 'FK_PRODAJA_ZAPOSLENI_REGISTAR')
alter table Prodaja
   drop constraint FK_PRODAJA_ZAPOSLENI_REGISTAR
go

if exists (select 1
   from sys.sysreferences r join sys.sysobjects o on (o.id = r.constid and o.type = 'F')
   where r.fkeyid = object_id('"Radna mjesta u organizacionoj jedinici"') and o.name = 'FK_RADNA MJ_ORGANIZAC_ORGANIZA')
alter table "Radna mjesta u organizacionoj jedinici"
   drop constraint "FK_RADNA MJ_ORGANIZAC_ORGANIZA"
go

if exists (select 1
   from sys.sysreferences r join sys.sysobjects o on (o.id = r.constid and o.type = 'F')
   where r.fkeyid = object_id('"Radna mjesta u organizacionoj jedinici"') and o.name = 'FK_RADNA MJ_RADNO MJE_KATALOG')
alter table "Radna mjesta u organizacionoj jedinici"
   drop constraint "FK_RADNA MJ_RADNO MJE_KATALOG"
go

if exists (select 1
   from sys.sysreferences r join sys.sysobjects o on (o.id = r.constid and o.type = 'F')
   where r.fkeyid = object_id('"Raspored backupa"') and o.name = 'FK_RASPORED_UCESTALOS_UCESTALO')
alter table "Raspored backupa"
   drop constraint FK_RASPORED_UCESTALOS_UCESTALO
go

if exists (select 1
   from sys.sysreferences r join sys.sysobjects o on (o.id = r.constid and o.type = 'F')
   where r.fkeyid = object_id('"Raspored na radna mjesta"') and o.name = 'FK_RASPORED_KADROVI U_ORGANIZA')
alter table "Raspored na radna mjesta"
   drop constraint "FK_RASPORED_KADROVI U_ORGANIZA"
go

if exists (select 1
   from sys.sysreferences r join sys.sysobjects o on (o.id = r.constid and o.type = 'F')
   where r.fkeyid = object_id('"Raspored na radna mjesta"') and o.name = 'FK_RASPORED_RASPORED _KATALOG')
alter table "Raspored na radna mjesta"
   drop constraint "FK_RASPORED_RASPORED _KATALOG"
go

if exists (select 1
   from sys.sysreferences r join sys.sysobjects o on (o.id = r.constid and o.type = 'F')
   where r.fkeyid = object_id('"Raspored na radna mjesta"') and o.name = 'FK_RASPORED_RASPORED _REGISTAR')
alter table "Raspored na radna mjesta"
   drop constraint "FK_RASPORED_RASPORED _REGISTAR"
go

if exists (select 1
   from sys.sysreferences r join sys.sysobjects o on (o.id = r.constid and o.type = 'F')
   where r.fkeyid = object_id('"Raspored na radna mjesta"') and o.name = 'FK_RASPORED_TIPIZACIJ_VRSTA RA')
alter table "Raspored na radna mjesta"
   drop constraint "FK_RASPORED_TIPIZACIJ_VRSTA RA"
go

if exists (select 1
   from sys.sysreferences r join sys.sysobjects o on (o.id = r.constid and o.type = 'F')
   where r.fkeyid = object_id('Region') and o.name = 'FK_REGION_ADMINISTR_NASELJEN')
alter table Region
   drop constraint FK_REGION_ADMINISTR_NASELJEN
go

if exists (select 1
   from sys.sysreferences r join sys.sysobjects o on (o.id = r.constid and o.type = 'F')
   where r.fkeyid = object_id('Region') and o.name = 'FK_REGION_MATICNA D_DRAVA')
alter table Region
   drop constraint "FK_REGION_MATICNA D_DRAVA"
go

if exists (select 1
   from sys.sysreferences r join sys.sysobjects o on (o.id = r.constid and o.type = 'F')
   where r.fkeyid = object_id('Region') and o.name = 'FK_REGION_TIPIZACIJ_TIP REGI')
alter table Region
   drop constraint "FK_REGION_TIPIZACIJ_TIP REGI"
go

if exists (select 1
   from sys.sysreferences r join sys.sysobjects o on (o.id = r.constid and o.type = 'F')
   where r.fkeyid = object_id('"Registar zaposlenih"') and o.name = 'FK_REGISTAR_ZAPOŠLJAV_POSLOVNI')
alter table "Registar zaposlenih"
   drop constraint FK_REGISTAR_ZAPOŠLJAV_POSLOVNI
go

if exists (select 1
   from sys.sysreferences r join sys.sysobjects o on (o.id = r.constid and o.type = 'F')
   where r.fkeyid = object_id('"Restrikcija atributa"') and o.name = 'FK_RESTRIKC_ATRIBUTI _ATRIBUT')
alter table "Restrikcija atributa"
   drop constraint "FK_RESTRIKC_ATRIBUTI _ATRIBUT"
go

if exists (select 1
   from sys.sysreferences r join sys.sysobjects o on (o.id = r.constid and o.type = 'F')
   where r.fkeyid = object_id('"Restrikcija atributa"') and o.name = 'FK_RESTRIKC_ROLA OBUH_ROLA2')
alter table "Restrikcija atributa"
   drop constraint "FK_RESTRIKC_ROLA OBUH_ROLA2"
go

if exists (select 1
   from sys.sysreferences r join sys.sysobjects o on (o.id = r.constid and o.type = 'F')
   where r.fkeyid = object_id('"Restrikcija nad tabelama"') and o.name = 'FK_RESTRIKC_ROLA OBUH_ROLA')
alter table "Restrikcija nad tabelama"
   drop constraint "FK_RESTRIKC_ROLA OBUH_ROLA"
go

if exists (select 1
   from sys.sysreferences r join sys.sysobjects o on (o.id = r.constid and o.type = 'F')
   where r.fkeyid = object_id('"Restrikcija nad tabelama"') and o.name = 'FK_RESTRIKC_TABELE PR_TABELA')
alter table "Restrikcija nad tabelama"
   drop constraint "FK_RESTRIKC_TABELE PR_TABELA"
go

if exists (select 1
   from sys.sysreferences r join sys.sysobjects o on (o.id = r.constid and o.type = 'F')
   where r.fkeyid = object_id('Rola') and o.name = 'FK_ROLA_ROLE POSL_POSLOVNI')
alter table Rola
   drop constraint "FK_ROLA_ROLE POSL_POSLOVNI"
go

if exists (select 1
   from sys.sysreferences r join sys.sysobjects o on (o.id = r.constid and o.type = 'F')
   where r.fkeyid = object_id('"Sadri atribute"') and o.name = 'FK_SADRI A_PRIPADAJU_ATRIBUT')
alter table "Sadri atribute"
   drop constraint "FK_SADRI A_PRIPADAJU_ATRIBUT"
go

if exists (select 1
   from sys.sysreferences r join sys.sysobjects o on (o.id = r.constid and o.type = 'F')
   where r.fkeyid = object_id('"Sadri atribute"') and o.name = 'FK_SADRI A_SADRI AT_TABELA')
alter table "Sadri atribute"
   drop constraint "FK_SADRI A_SADRI AT_TABELA"
go

if exists (select 1
   from sys.sysreferences r join sys.sysobjects o on (o.id = r.constid and o.type = 'F')
   where r.fkeyid = object_id('"Sadri podsisteme"') and o.name = 'FK_SADRI P_PODSISTEM_SISTEM I')
alter table "Sadri podsisteme"
   drop constraint "FK_SADRI P_PODSISTEM_SISTEM I"
go

if exists (select 1
   from sys.sysreferences r join sys.sysobjects o on (o.id = r.constid and o.type = 'F')
   where r.fkeyid = object_id('"Sadri podsisteme"') and o.name = 'FK_SADRI P_SISTEM_SISTEM I')
alter table "Sadri podsisteme"
   drop constraint "FK_SADRI P_SISTEM_SISTEM I"
go

if exists (select 1
   from sys.sysreferences r join sys.sysobjects o on (o.id = r.constid and o.type = 'F')
   where r.fkeyid = object_id('"Sadri tabele"') and o.name = 'FK_SADRI T_PRIPADAJU_TABELA')
alter table "Sadri tabele"
   drop constraint "FK_SADRI T_PRIPADAJU_TABELA"
go

if exists (select 1
   from sys.sysreferences r join sys.sysobjects o on (o.id = r.constid and o.type = 'F')
   where r.fkeyid = object_id('"Sadri tabele"') and o.name = 'FK_SADRI T_SADRI TA_SISTEM I')
alter table "Sadri tabele"
   drop constraint "FK_SADRI T_SADRI TA_SISTEM I"
go

if exists (select 1
   from sys.sysreferences r join sys.sysobjects o on (o.id = r.constid and o.type = 'F')
   where r.fkeyid = object_id('"Sastav drava"') and o.name = 'FK_SASTAV D_DRAVA CL_DRAVA')
alter table "Sastav drava"
   drop constraint "FK_SASTAV D_DRAVA CL_DRAVA"
go

if exists (select 1
   from sys.sysreferences r join sys.sysobjects o on (o.id = r.constid and o.type = 'F')
   where r.fkeyid = object_id('"Sastav drava"') and o.name = 'FK_SASTAV D_SLOENA D_DRAVA')
alter table "Sastav drava"
   drop constraint "FK_SASTAV D_SLOENA D_DRAVA"
go

if exists (select 1
   from sys.sysreferences r join sys.sysobjects o on (o.id = r.constid and o.type = 'F')
   where r.fkeyid = object_id('"Sastav regiona"') and o.name = 'FK_SASTAV R_REGION U _REGION')
alter table "Sastav regiona"
   drop constraint "FK_SASTAV R_REGION U _REGION"
go

if exists (select 1
   from sys.sysreferences r join sys.sysobjects o on (o.id = r.constid and o.type = 'F')
   where r.fkeyid = object_id('"Sastav regiona"') and o.name = 'FK_SASTAV R_SASTAVLJE_REGION')
alter table "Sastav regiona"
   drop constraint "FK_SASTAV R_SASTAVLJE_REGION"
go

if exists (select 1
   from sys.sysreferences r join sys.sysobjects o on (o.id = r.constid and o.type = 'F')
   where r.fkeyid = object_id('"Sistem ili podsistem"') and o.name = 'FK_SISTEM I_RESURSI P_POSLOVNI')
alter table "Sistem ili podsistem"
   drop constraint "FK_SISTEM I_RESURSI P_POSLOVNI"
go

if exists (select 1
   from sys.sysreferences r join sys.sysobjects o on (o.id = r.constid and o.type = 'F')
   where r.fkeyid = object_id('Sistematizacija') and o.name = 'FK_SISTEMAT_SISTEMATI_POSLOVNI')
alter table Sistematizacija
   drop constraint FK_SISTEMAT_SISTEMATI_POSLOVNI
go

if exists (select 1
   from sys.sysreferences r join sys.sysobjects o on (o.id = r.constid and o.type = 'F')
   where r.fkeyid = object_id('"Sloena organizaciona jedinica"') and o.name = 'FK_SLOENA _MATICNA O_ORGANIZA')
alter table "Sloena organizaciona jedinica"
   drop constraint "FK_SLOENA _MATICNA O_ORGANIZA"
go

if exists (select 1
   from sys.sysreferences r join sys.sysobjects o on (o.id = r.constid and o.type = 'F')
   where r.fkeyid = object_id('"Sloena organizaciona jedinica"') and o.name = 'FK_SLOENA _ORGANIZAC_ORGANIZA')
alter table "Sloena organizaciona jedinica"
   drop constraint "FK_SLOENA _ORGANIZAC_ORGANIZA"
go

if exists (select 1
   from sys.sysreferences r join sys.sysobjects o on (o.id = r.constid and o.type = 'F')
   where r.fkeyid = object_id('"Sloeni poslovni sistem"') and o.name = 'FK_SLOENI _MATICNI P_POSLOVNI')
alter table "Sloeni poslovni sistem"
   drop constraint "FK_SLOENI _MATICNI P_POSLOVNI"
go

if exists (select 1
   from sys.sysreferences r join sys.sysobjects o on (o.id = r.constid and o.type = 'F')
   where r.fkeyid = object_id('"Sloeni poslovni sistem"') and o.name = 'FK_SLOENI _SISTEM U _POSLOVNI')
alter table "Sloeni poslovni sistem"
   drop constraint "FK_SLOENI _SISTEM U _POSLOVNI"
go

if exists (select 1
   from sys.sysreferences r join sys.sysobjects o on (o.id = r.constid and o.type = 'F')
   where r.fkeyid = object_id('"Sloeni poslovni sistem"') and o.name = 'FK_SLOENI _TIPIZACIJ_TIP SLO')
alter table "Sloeni poslovni sistem"
   drop constraint "FK_SLOENI _TIPIZACIJ_TIP SLO"
go

if exists (select 1
   from sys.sysreferences r join sys.sysobjects o on (o.id = r.constid and o.type = 'F')
   where r.fkeyid = object_id('"Stavka maloprodaje"') and o.name = 'FK_STAVKA M_LIJEK U P_LIJEK U')
alter table "Stavka maloprodaje"
   drop constraint "FK_STAVKA M_LIJEK U P_LIJEK U"
go

if exists (select 1
   from sys.sysreferences r join sys.sysobjects o on (o.id = r.constid and o.type = 'F')
   where r.fkeyid = object_id('"Stavka maloprodaje"') and o.name = 'FK_STAVKA M_PRODAJA U_PRODAJA')
alter table "Stavka maloprodaje"
   drop constraint "FK_STAVKA M_PRODAJA U_PRODAJA"
go

if exists (select 1
   from sys.sysreferences r join sys.sysobjects o on (o.id = r.constid and o.type = 'F')
   where r.fkeyid = object_id('"Stavka nabavke iz centralnog skladista"') and o.name = 'FK_STAVKA N_LIJEK U N_LIJEK U2')
alter table "Stavka nabavke iz centralnog skladista"
   drop constraint "FK_STAVKA N_LIJEK U N_LIJEK U2"
go

if exists (select 1
   from sys.sysreferences r join sys.sysobjects o on (o.id = r.constid and o.type = 'F')
   where r.fkeyid = object_id('"Stavka nabavke iz centralnog skladista"') and o.name = 'FK_STAVKA N_NABAVKA U_NABAVKA2')
alter table "Stavka nabavke iz centralnog skladista"
   drop constraint "FK_STAVKA N_NABAVKA U_NABAVKA2"
go

if exists (select 1
   from sys.sysreferences r join sys.sysobjects o on (o.id = r.constid and o.type = 'F')
   where r.fkeyid = object_id('"Stavka nabavke iz poslovnice"') and o.name = 'FK_STAVKA N_LIJEK U N_LIJEK U')
alter table "Stavka nabavke iz poslovnice"
   drop constraint "FK_STAVKA N_LIJEK U N_LIJEK U"
go

if exists (select 1
   from sys.sysreferences r join sys.sysobjects o on (o.id = r.constid and o.type = 'F')
   where r.fkeyid = object_id('"Stavka nabavke iz poslovnice"') and o.name = 'FK_STAVKA N_NABAVKA U_NABAVKA3')
alter table "Stavka nabavke iz poslovnice"
   drop constraint "FK_STAVKA N_NABAVKA U_NABAVKA3"
go

if exists (select 1
   from sys.sysreferences r join sys.sysobjects o on (o.id = r.constid and o.type = 'F')
   where r.fkeyid = object_id('"Stavka nabavke od poslovnog saradnika"') and o.name = 'FK_STAVKA N_LIJEK U N_LIJEK PO')
alter table "Stavka nabavke od poslovnog saradnika"
   drop constraint "FK_STAVKA N_LIJEK U N_LIJEK PO"
go

if exists (select 1
   from sys.sysreferences r join sys.sysobjects o on (o.id = r.constid and o.type = 'F')
   where r.fkeyid = object_id('"Stavka nabavke od poslovnog saradnika"') and o.name = 'FK_STAVKA N_NABAVKA U_NABAVKA')
alter table "Stavka nabavke od poslovnog saradnika"
   drop constraint "FK_STAVKA N_NABAVKA U_NABAVKA"
go

if exists (select 1
   from sys.sysreferences r join sys.sysobjects o on (o.id = r.constid and o.type = 'F')
   where r.fkeyid = object_id('"Stavka veleprodaje"') and o.name = 'FK_STAVKA V_LIJEK U P_LIJEK U')
alter table "Stavka veleprodaje"
   drop constraint "FK_STAVKA V_LIJEK U P_LIJEK U"
go

if exists (select 1
   from sys.sysreferences r join sys.sysobjects o on (o.id = r.constid and o.type = 'F')
   where r.fkeyid = object_id('"Stavka veleprodaje"') and o.name = 'FK_STAVKA V_PRODAJA I_PRODAJA')
alter table "Stavka veleprodaje"
   drop constraint "FK_STAVKA V_PRODAJA I_PRODAJA"
go

if exists (select 1
   from sys.sysreferences r join sys.sysobjects o on (o.id = r.constid and o.type = 'F')
   where r.fkeyid = object_id('"Struktura atributa"') and o.name = 'FK_STRUKTUR_ATRIBUT_ATRIBUT')
alter table "Struktura atributa"
   drop constraint FK_STRUKTUR_ATRIBUT_ATRIBUT
go

if exists (select 1
   from sys.sysreferences r join sys.sysobjects o on (o.id = r.constid and o.type = 'F')
   where r.fkeyid = object_id('"Struktura atributa"') and o.name = 'FK_STRUKTUR_SADRANI _ATRIBUT')
alter table "Struktura atributa"
   drop constraint "FK_STRUKTUR_SADRANI _ATRIBUT"
go

if exists (select 1
   from sys.sysreferences r join sys.sysobjects o on (o.id = r.constid and o.type = 'F')
   where r.fkeyid = object_id('Tabela') and o.name = 'FK_TABELA_RESURSI P_POSLOVNI')
alter table Tabela
   drop constraint "FK_TABELA_RESURSI P_POSLOVNI"
go

if exists (select 1
   from sys.sysreferences r join sys.sysobjects o on (o.id = r.constid and o.type = 'F')
   where r.fkeyid = object_id('"Trajni materijalni resurs"') and o.name = 'FK_TRAJNI M_RESURS DO_NABAVKA')
alter table "Trajni materijalni resurs"
   drop constraint "FK_TRAJNI M_RESURS DO_NABAVKA"
go

if exists (select 1
   from sys.sysreferences r join sys.sysobjects o on (o.id = r.constid and o.type = 'F')
   where r.fkeyid = object_id('"Trajni materijalni resurs"') and o.name = 'FK_TRAJNI M_RESURS PR_POSLOVNI')
alter table "Trajni materijalni resurs"
   drop constraint "FK_TRAJNI M_RESURS PR_POSLOVNI"
go

if exists (select 1
   from sys.sysreferences r join sys.sysobjects o on (o.id = r.constid and o.type = 'F')
   where r.fkeyid = object_id('"Trajni materijalni resurs"') and o.name = 'FK_TRAJNI M_TIPIZACIJ_TIP TRAJ')
alter table "Trajni materijalni resurs"
   drop constraint "FK_TRAJNI M_TIPIZACIJ_TIP TRAJ"
go

if exists (select 1
   from sys.sysreferences r join sys.sysobjects o on (o.id = r.constid and o.type = 'F')
   where r.fkeyid = object_id('Ugovor') and o.name = 'FK_UGOVOR_ODGOVORAN_REGISTAR')
alter table Ugovor
   drop constraint FK_UGOVOR_ODGOVORAN_REGISTAR
go

if exists (select 1
   from sys.sysreferences r join sys.sysobjects o on (o.id = r.constid and o.type = 'F')
   where r.fkeyid = object_id('Ugovor') and o.name = 'FK_UGOVOR_POTPISUJE_POSLOVNI')
alter table Ugovor
   drop constraint FK_UGOVOR_POTPISUJE_POSLOVNI
go

if exists (select 1
   from sys.sysreferences r join sys.sysobjects o on (o.id = r.constid and o.type = 'F')
   where r.fkeyid = object_id('Ugovor') and o.name = 'FK_UGOVOR_STATUS UG_STATUS U')
alter table Ugovor
   drop constraint "FK_UGOVOR_STATUS UG_STATUS U"
go

if exists (select 1
   from sys.sysreferences r join sys.sysobjects o on (o.id = r.constid and o.type = 'F')
   where r.fkeyid = object_id('Ugovor') and o.name = 'FK_UGOVOR_TIPIZACIJ_TIP UGOV')
alter table Ugovor
   drop constraint "FK_UGOVOR_TIPIZACIJ_TIP UGOV"
go

if exists (select 1
   from sys.sysreferences r join sys.sysobjects o on (o.id = r.constid and o.type = 'F')
   where r.fkeyid = object_id('"Školska sprema"') and o.name = 'FK_ŠKOLSKA _KOJE ŠKOL_NIVO OBR')
alter table "Školska sprema"
   drop constraint "FK_ŠKOLSKA _KOJE ŠKOL_NIVO OBR"
go

if exists (select 1
            from  sysindexes
           where  id    = object_id('"Adresni podaci"')
            and   name  = 'Mjesto adrese_FK'
            and   indid > 0
            and   indid < 255)
   drop index "Adresni podaci"."Mjesto adrese_FK"
go

if exists (select 1
            from  sysindexes
           where  id    = object_id('"Adresni podaci"')
            and   name  = 'Kontakt podaci_FK'
            and   indid > 0
            and   indid < 255)
   drop index "Adresni podaci"."Kontakt podaci_FK"
go

if exists (select 1
            from  sysindexes
           where  id    = object_id('"Adresni podaci"')
            and   name  = 'Kod drugog pravnog lica_FK'
            and   indid > 0
            and   indid < 255)
   drop index "Adresni podaci"."Kod drugog pravnog lica_FK"
go

if exists (select 1
            from  sysobjects
           where  id = object_id('"Adresni podaci"')
            and   type = 'U')
   drop table "Adresni podaci"
go

if exists (select 1
            from  sysindexes
           where  id    = object_id('Atribut')
            and   name  = 'Resursi poslovnog sistema2_FK'
            and   indid > 0
            and   indid < 255)
   drop index Atribut."Resursi poslovnog sistema2_FK"
go

if exists (select 1
            from  sysobjects
           where  id = object_id('Atribut')
            and   type = 'U')
   drop table Atribut
go

if exists (select 1
            from  sysindexes
           where  id    = object_id('"Backup datoteka"')
            and   name  = 'Lokacija datoteka_FK'
            and   indid > 0
            and   indid < 255)
   drop index "Backup datoteka"."Lokacija datoteka_FK"
go

if exists (select 1
            from  sysindexes
           where  id    = object_id('"Backup datoteka"')
            and   name  = 'Fajlovi generisani u zadatku_FK'
            and   indid > 0
            and   indid < 255)
   drop index "Backup datoteka"."Fajlovi generisani u zadatku_FK"
go

if exists (select 1
            from  sysobjects
           where  id = object_id('"Backup datoteka"')
            and   type = 'U')
   drop table "Backup datoteka"
go

if exists (select 1
            from  sysindexes
           where  id    = object_id('"Backup zadatak"')
            and   name  = 'Zadaci u rasporedu_FK'
            and   indid > 0
            and   indid < 255)
   drop index "Backup zadatak"."Zadaci u rasporedu_FK"
go

if exists (select 1
            from  sysindexes
           where  id    = object_id('"Backup zadatak"')
            and   name  = 'Tipizacija backupa_FK'
            and   indid > 0
            and   indid < 255)
   drop index "Backup zadatak"."Tipizacija backupa_FK"
go

if exists (select 1
            from  sysindexes
           where  id    = object_id('"Backup zadatak"')
            and   name  = 'Stanje backupa_FK'
            and   indid > 0
            and   indid < 255)
   drop index "Backup zadatak"."Stanje backupa_FK"
go

if exists (select 1
            from  sysobjects
           where  id = object_id('"Backup zadatak"')
            and   type = 'U')
   drop table "Backup zadatak"
go

if exists (select 1
            from  sysindexes
           where  id    = object_id('Drava')
            and   name  = 'Tekuce uredenje_FK'
            and   indid > 0
            and   indid < 255)
   drop index Drava."Tekuce uredenje_FK"
go

if exists (select 1
            from  sysindexes
           where  id    = object_id('Drava')
            and   name  = 'Glavni grad_FK'
            and   indid > 0
            and   indid < 255)
   drop index Drava."Glavni grad_FK"
go

if exists (select 1
            from  sysobjects
           where  id = object_id('Drava')
            and   type = 'U')
   drop table Drava
go

if exists (select 1
            from  sysindexes
           where  id    = object_id('Dravljanstvo')
            and   name  = 'Dravljanstvo_FK'
            and   indid > 0
            and   indid < 255)
   drop index Dravljanstvo.Dravljanstvo_FK
go

if exists (select 1
            from  sysindexes
           where  id    = object_id('Dravljanstvo')
            and   name  = 'Dravljanstvo2_FK'
            and   indid > 0
            and   indid < 255)
   drop index Dravljanstvo.Dravljanstvo2_FK
go

if exists (select 1
            from  sysobjects
           where  id = object_id('Dravljanstvo')
            and   type = 'U')
   drop table Dravljanstvo
go

if exists (select 1
            from  sysobjects
           where  id = object_id('"Dravno uredenje"')
            and   type = 'U')
   drop table "Dravno uredenje"
go

if exists (select 1
            from  sysindexes
           where  id    = object_id('"Evidencija dogadjaja"')
            and   name  = 'Tipizacija dogadaja_FK'
            and   indid > 0
            and   indid < 255)
   drop index "Evidencija dogadjaja"."Tipizacija dogadaja_FK"
go

if exists (select 1
            from  sysindexes
           where  id    = object_id('"Evidencija dogadjaja"')
            and   name  = 'Izvršena akcija_FK'
            and   indid > 0
            and   indid < 255)
   drop index "Evidencija dogadjaja"."Izvršena akcija_FK"
go

if exists (select 1
            from  sysobjects
           where  id = object_id('"Evidencija dogadjaja"')
            and   type = 'U')
   drop table "Evidencija dogadjaja"
go

if exists (select 1
            from  sysindexes
           where  id    = object_id('"Evidencija gresaka"')
            and   name  = 'Prijavljeni korisnik_FK'
            and   indid > 0
            and   indid < 255)
   drop index "Evidencija gresaka"."Prijavljeni korisnik_FK"
go

if exists (select 1
            from  sysobjects
           where  id = object_id('"Evidencija gresaka"')
            and   type = 'U')
   drop table "Evidencija gresaka"
go

if exists (select 1
            from  sysindexes
           where  id    = object_id('"Evidencija pristupa"')
            and   name  = 'Korisnik pristupa sistemu_FK'
            and   indid > 0
            and   indid < 255)
   drop index "Evidencija pristupa"."Korisnik pristupa sistemu_FK"
go

if exists (select 1
            from  sysobjects
           where  id = object_id('"Evidencija pristupa"')
            and   type = 'U')
   drop table "Evidencija pristupa"
go

if exists (select 1
            from  sysindexes
           where  id    = object_id('"Glavni grad"')
            and   name  = 'Glavni grad u dravi_FK'
            and   indid > 0
            and   indid < 255)
   drop index "Glavni grad"."Glavni grad u dravi_FK"
go

if exists (select 1
            from  sysindexes
           where  id    = object_id('"Glavni grad"')
            and   name  = 'Glavni grad_FK'
            and   indid > 0
            and   indid < 255)
   drop index "Glavni grad"."Glavni grad_FK"
go

if exists (select 1
            from  sysobjects
           where  id = object_id('"Glavni grad"')
            and   type = 'U')
   drop table "Glavni grad"
go

if exists (select 1
            from  sysindexes
           where  id    = object_id('"Istorija uredenja"')
            and   name  = 'Uredenje drave_FK'
            and   indid > 0
            and   indid < 255)
   drop index "Istorija uredenja"."Uredenje drave_FK"
go

if exists (select 1
            from  sysindexes
           where  id    = object_id('"Istorija uredenja"')
            and   name  = 'Kroz istoriju_FK'
            and   indid > 0
            and   indid < 255)
   drop index "Istorija uredenja"."Kroz istoriju_FK"
go

if exists (select 1
            from  sysobjects
           where  id = object_id('"Istorija uredenja"')
            and   type = 'U')
   drop table "Istorija uredenja"
go

if exists (select 1
            from  sysindexes
           where  id    = object_id('"Izabrani tipovi organizacione jedinice"')
            and   name  = 'Izbor tipizacije po poslovnom sistemu_FK'
            and   indid > 0
            and   indid < 255)
   drop index "Izabrani tipovi organizacione jedinice"."Izbor tipizacije po poslovnom sistemu_FK"
go

if exists (select 1
            from  sysindexes
           where  id    = object_id('"Izabrani tipovi organizacione jedinice"')
            and   name  = 'Izabrana tipizacija organizacione jedinice_FK'
            and   indid > 0
            and   indid < 255)
   drop index "Izabrani tipovi organizacione jedinice"."Izabrana tipizacija organizacione jedinice_FK"
go

if exists (select 1
            from  sysobjects
           where  id = object_id('"Izabrani tipovi organizacione jedinice"')
            and   type = 'U')
   drop table "Izabrani tipovi organizacione jedinice"
go

if exists (select 1
            from  sysindexes
           where  id    = object_id('Izvještaj')
            and   name  = 'Tipizacija izvještaja_FK'
            and   indid > 0
            and   indid < 255)
   drop index Izvještaj."Tipizacija izvještaja_FK"
go

if exists (select 1
            from  sysindexes
           where  id    = object_id('Izvještaj')
            and   name  = 'Kreira izvještaj_FK'
            and   indid > 0
            and   indid < 255)
   drop index Izvještaj."Kreira izvještaj_FK"
go

if exists (select 1
            from  sysobjects
           where  id = object_id('Izvještaj')
            and   type = 'U')
   drop table Izvještaj
go

if exists (select 1
            from  sysindexes
           where  id    = object_id('"Izvoz izvještaja"')
            and   name  = 'Eksportovanje izvještaja_FK'
            and   indid > 0
            and   indid < 255)
   drop index "Izvoz izvještaja"."Eksportovanje izvještaja_FK"
go

if exists (select 1
            from  sysobjects
           where  id = object_id('"Izvoz izvještaja"')
            and   type = 'U')
   drop table "Izvoz izvještaja"
go

if exists (select 1
            from  sysindexes
           where  id    = object_id('"Katalog radnih mjesta"')
            and   name  = 'Ima radna mjesta_FK'
            and   indid > 0
            and   indid < 255)
   drop index "Katalog radnih mjesta"."Ima radna mjesta_FK"
go

if exists (select 1
            from  sysobjects
           where  id = object_id('"Katalog radnih mjesta"')
            and   type = 'U')
   drop table "Katalog radnih mjesta"
go

if exists (select 1
            from  sysindexes
           where  id    = object_id('"Katalog zanimanja"')
            and   name  = 'Registrovana zanimanja_FK'
            and   indid > 0
            and   indid < 255)
   drop index "Katalog zanimanja"."Registrovana zanimanja_FK"
go

if exists (select 1
            from  sysobjects
           where  id = object_id('"Katalog zanimanja"')
            and   type = 'U')
   drop table "Katalog zanimanja"
go

if exists (select 1
            from  sysindexes
           where  id    = object_id('"Katalog zvanja"')
            and   name  = 'Katalog zvanja_FK'
            and   indid > 0
            and   indid < 255)
   drop index "Katalog zvanja"."Katalog zvanja_FK"
go

if exists (select 1
            from  sysobjects
           where  id = object_id('"Katalog zvanja"')
            and   type = 'U')
   drop table "Katalog zvanja"
go

if exists (select 1
            from  sysindexes
           where  id    = object_id('"Korisnicki nalog"')
            and   name  = 'Registrovani korisnici_FK'
            and   indid > 0
            and   indid < 255)
   drop index "Korisnicki nalog"."Registrovani korisnici_FK"
go

if exists (select 1
            from  sysindexes
           where  id    = object_id('"Korisnicki nalog"')
            and   name  = 'Nalog zaposlenog_FK'
            and   indid > 0
            and   indid < 255)
   drop index "Korisnicki nalog"."Nalog zaposlenog_FK"
go

if exists (select 1
            from  sysobjects
           where  id = object_id('"Korisnicki nalog"')
            and   type = 'U')
   drop table "Korisnicki nalog"
go

if exists (select 1
            from  sysindexes
           where  id    = object_id('Lijek')
            and   name  = 'Tipizacija lijeka_FK'
            and   indid > 0
            and   indid < 255)
   drop index Lijek."Tipizacija lijeka_FK"
go

if exists (select 1
            from  sysindexes
           where  id    = object_id('Lijek')
            and   name  = 'Oblik lijeka_FK'
            and   indid > 0
            and   indid < 255)
   drop index Lijek."Oblik lijeka_FK"
go

if exists (select 1
            from  sysobjects
           where  id = object_id('Lijek')
            and   type = 'U')
   drop table Lijek
go

if exists (select 1
            from  sysindexes
           where  id    = object_id('"Lijek na receptu"')
            and   name  = 'Recept za lijek_FK'
            and   indid > 0
            and   indid < 255)
   drop index "Lijek na receptu"."Recept za lijek_FK"
go

if exists (select 1
            from  sysindexes
           where  id    = object_id('"Lijek na receptu"')
            and   name  = 'Lijek ima recept_FK'
            and   indid > 0
            and   indid < 255)
   drop index "Lijek na receptu"."Lijek ima recept_FK"
go

if exists (select 1
            from  sysobjects
           where  id = object_id('"Lijek na receptu"')
            and   type = 'U')
   drop table "Lijek na receptu"
go

if exists (select 1
            from  sysindexes
           where  id    = object_id('"Lijek poslovnog saradnika"')
            and   name  = 'Poslovni saradnik ima lijek_FK'
            and   indid > 0
            and   indid < 255)
   drop index "Lijek poslovnog saradnika"."Poslovni saradnik ima lijek_FK"
go

if exists (select 1
            from  sysindexes
           where  id    = object_id('"Lijek poslovnog saradnika"')
            and   name  = 'Lijek pripada poslovnom saradniku_FK'
            and   indid > 0
            and   indid < 255)
   drop index "Lijek poslovnog saradnika"."Lijek pripada poslovnom saradniku_FK"
go

if exists (select 1
            from  sysobjects
           where  id = object_id('"Lijek poslovnog saradnika"')
            and   type = 'U')
   drop table "Lijek poslovnog saradnika"
go

if exists (select 1
            from  sysindexes
           where  id    = object_id('"Lijek u centralnom skladištu"')
            and   name  = 'Lijek pripada centralnom skladištu_FK'
            and   indid > 0
            and   indid < 255)
   drop index "Lijek u centralnom skladištu"."Lijek pripada centralnom skladištu_FK"
go

if exists (select 1
            from  sysindexes
           where  id    = object_id('"Lijek u centralnom skladištu"')
            and   name  = 'Centralno skladište ima lijek_FK'
            and   indid > 0
            and   indid < 255)
   drop index "Lijek u centralnom skladištu"."Centralno skladište ima lijek_FK"
go

if exists (select 1
            from  sysobjects
           where  id = object_id('"Lijek u centralnom skladištu"')
            and   type = 'U')
   drop table "Lijek u centralnom skladištu"
go

if exists (select 1
            from  sysindexes
           where  id    = object_id('"Lijek u poslovnici"')
            and   name  = 'Poslovnica ima lijek_FK'
            and   indid > 0
            and   indid < 255)
   drop index "Lijek u poslovnici"."Poslovnica ima lijek_FK"
go

if exists (select 1
            from  sysindexes
           where  id    = object_id('"Lijek u poslovnici"')
            and   name  = 'Lijek pripada poslovnici_FK'
            and   indid > 0
            and   indid < 255)
   drop index "Lijek u poslovnici"."Lijek pripada poslovnici_FK"
go

if exists (select 1
            from  sysobjects
           where  id = object_id('"Lijek u poslovnici"')
            and   type = 'U')
   drop table "Lijek u poslovnici"
go

if exists (select 1
            from  sysindexes
           where  id    = object_id('"Lista zvanja"')
            and   name  = 'Obuhvata zvanja_FK'
            and   indid > 0
            and   indid < 255)
   drop index "Lista zvanja"."Obuhvata zvanja_FK"
go

if exists (select 1
            from  sysindexes
           where  id    = object_id('"Lista zvanja"')
            and   name  = 'Lista zvanja_FK'
            and   indid > 0
            and   indid < 255)
   drop index "Lista zvanja"."Lista zvanja_FK"
go

if exists (select 1
            from  sysobjects
           where  id = object_id('"Lista zvanja"')
            and   type = 'U')
   drop table "Lista zvanja"
go

if exists (select 1
            from  sysobjects
           where  id = object_id('Lokacija')
            and   type = 'U')
   drop table Lokacija
go

if exists (select 1
            from  sysobjects
           where  id = object_id('"Metoda placanja"')
            and   type = 'U')
   drop table "Metoda placanja"
go

if exists (select 1
            from  sysindexes
           where  id    = object_id('"Mjesna zajednica"')
            and   name  = 'Mjesna kancelarija_FK'
            and   indid > 0
            and   indid < 255)
   drop index "Mjesna zajednica"."Mjesna kancelarija_FK"
go

if exists (select 1
            from  sysindexes
           where  id    = object_id('"Mjesna zajednica"')
            and   name  = 'Ima mjesne zajednice_FK'
            and   indid > 0
            and   indid < 255)
   drop index "Mjesna zajednica"."Ima mjesne zajednice_FK"
go

if exists (select 1
            from  sysobjects
           where  id = object_id('"Mjesna zajednica"')
            and   type = 'U')
   drop table "Mjesna zajednica"
go

if exists (select 1
            from  sysindexes
           where  id    = object_id('"Mjesno pokrivanje naselja"')
            and   name  = 'Mjesno pokrivanje naselja_FK'
            and   indid > 0
            and   indid < 255)
   drop index "Mjesno pokrivanje naselja"."Mjesno pokrivanje naselja_FK"
go

if exists (select 1
            from  sysindexes
           where  id    = object_id('"Mjesno pokrivanje naselja"')
            and   name  = 'Mjesno pokrivanje naselja2_FK'
            and   indid > 0
            and   indid < 255)
   drop index "Mjesno pokrivanje naselja"."Mjesno pokrivanje naselja2_FK"
go

if exists (select 1
            from  sysobjects
           where  id = object_id('"Mjesno pokrivanje naselja"')
            and   type = 'U')
   drop table "Mjesno pokrivanje naselja"
go

if exists (select 1
            from  sysindexes
           where  id    = object_id('Nabavka')
            and   name  = 'ima status_FK'
            and   indid > 0
            and   indid < 255)
   drop index Nabavka."ima status_FK"
go

if exists (select 1
            from  sysindexes
           where  id    = object_id('Nabavka')
            and   name  = 'Preuzimalac_FK'
            and   indid > 0
            and   indid < 255)
   drop index Nabavka.Preuzimalac_FK
go

if exists (select 1
            from  sysindexes
           where  id    = object_id('Nabavka')
            and   name  = 'Narucilac_FK'
            and   indid > 0
            and   indid < 255)
   drop index Nabavka.Narucilac_FK
go

if exists (select 1
            from  sysindexes
           where  id    = object_id('Nabavka')
            and   name  = 'Narudba u ugovoru_FK'
            and   indid > 0
            and   indid < 255)
   drop index Nabavka."Narudba u ugovoru_FK"
go

if exists (select 1
            from  sysobjects
           where  id = object_id('Nabavka')
            and   type = 'U')
   drop table Nabavka
go

if exists (select 1
            from  sysindexes
           where  id    = object_id('"Nabavka lijeka"')
            and   name  = 'Zaposleni izvrsio nabavku_FK'
            and   indid > 0
            and   indid < 255)
   drop index "Nabavka lijeka"."Zaposleni izvrsio nabavku_FK"
go

if exists (select 1
            from  sysindexes
           where  id    = object_id('"Nabavka lijeka"')
            and   name  = 'Status nabavljenog lijeka_FK'
            and   indid > 0
            and   indid < 255)
   drop index "Nabavka lijeka"."Status nabavljenog lijeka_FK"
go

if exists (select 1
            from  sysindexes
           where  id    = object_id('"Nabavka lijeka"')
            and   name  = 'Nabavka za organizacionu jedinicu_FK'
            and   indid > 0
            and   indid < 255)
   drop index "Nabavka lijeka"."Nabavka za organizacionu jedinicu_FK"
go

if exists (select 1
            from  sysobjects
           where  id = object_id('"Nabavka lijeka"')
            and   type = 'U')
   drop table "Nabavka lijeka"
go

if exists (select 1
            from  sysindexes
           where  id    = object_id('Nadleznost')
            and   name  = 'je podredjen_FK'
            and   indid > 0
            and   indid < 255)
   drop index Nadleznost."je podredjen_FK"
go

if exists (select 1
            from  sysindexes
           where  id    = object_id('Nadleznost')
            and   name  = 'je nadredjen_FK'
            and   indid > 0
            and   indid < 255)
   drop index Nadleznost."je nadredjen_FK"
go

if exists (select 1
            from  sysindexes
           where  id    = object_id('Nadleznost')
            and   name  = 'Nadleznosti u sistematizaciji_FK'
            and   indid > 0
            and   indid < 255)
   drop index Nadleznost."Nadleznosti u sistematizaciji_FK"
go

if exists (select 1
            from  sysobjects
           where  id = object_id('Nadleznost')
            and   type = 'U')
   drop table Nadleznost
go

if exists (select 1
            from  sysindexes
           where  id    = object_id('"Naseljeno mjesto"')
            and   name  = 'Sadri naselja_FK'
            and   indid > 0
            and   indid < 255)
   drop index "Naseljeno mjesto"."Sadri naselja_FK"
go

if exists (select 1
            from  sysobjects
           where  id = object_id('"Naseljeno mjesto"')
            and   type = 'U')
   drop table "Naseljeno mjesto"
go

if exists (select 1
            from  sysobjects
           where  id = object_id('"Nivo obrazovanja"')
            and   type = 'U')
   drop table "Nivo obrazovanja"
go

if exists (select 1
            from  sysobjects
           where  id = object_id('"Oblik lijeka"')
            and   type = 'U')
   drop table "Oblik lijeka"
go

if exists (select 1
            from  sysindexes
           where  id    = object_id('"Obrazuju za"')
            and   name  = 'Školske spreme_FK'
            and   indid > 0
            and   indid < 255)
   drop index "Obrazuju za"."Školske spreme_FK"
go

if exists (select 1
            from  sysindexes
           where  id    = object_id('"Obrazuju za"')
            and   name  = 'Obrazuju za2_FK'
            and   indid > 0
            and   indid < 255)
   drop index "Obrazuju za"."Obrazuju za2_FK"
go

if exists (select 1
            from  sysobjects
           where  id = object_id('"Obrazuju za"')
            and   type = 'U')
   drop table "Obrazuju za"
go

if exists (select 1
            from  sysindexes
           where  id    = object_id('"Obuhvata naselja"')
            and   name  = 'Obuhvata naselja_FK'
            and   indid > 0
            and   indid < 255)
   drop index "Obuhvata naselja"."Obuhvata naselja_FK"
go

if exists (select 1
            from  sysindexes
           where  id    = object_id('"Obuhvata naselja"')
            and   name  = 'Obuhvata naselja2_FK'
            and   indid > 0
            and   indid < 255)
   drop index "Obuhvata naselja"."Obuhvata naselja2_FK"
go

if exists (select 1
            from  sysobjects
           where  id = object_id('"Obuhvata naselja"')
            and   type = 'U')
   drop table "Obuhvata naselja"
go

if exists (select 1
            from  sysindexes
           where  id    = object_id('"Obuhvata opštine"')
            and   name  = 'Obuhvata opštine_FK'
            and   indid > 0
            and   indid < 255)
   drop index "Obuhvata opštine"."Obuhvata opštine_FK"
go

if exists (select 1
            from  sysindexes
           where  id    = object_id('"Obuhvata opštine"')
            and   name  = 'Obuhvata opštine2_FK'
            and   indid > 0
            and   indid < 255)
   drop index "Obuhvata opštine"."Obuhvata opštine2_FK"
go

if exists (select 1
            from  sysobjects
           where  id = object_id('"Obuhvata opštine"')
            and   type = 'U')
   drop table "Obuhvata opštine"
go

if exists (select 1
            from  sysindexes
           where  id    = object_id('Opština')
            and   name  = 'Središte opštine_FK'
            and   indid > 0
            and   indid < 255)
   drop index Opština."Središte opštine_FK"
go

if exists (select 1
            from  sysindexes
           where  id    = object_id('Opština')
            and   name  = 'Lokalna samouprava_FK'
            and   indid > 0
            and   indid < 255)
   drop index Opština."Lokalna samouprava_FK"
go

if exists (select 1
            from  sysobjects
           where  id = object_id('Opština')
            and   type = 'U')
   drop table Opština
go

if exists (select 1
            from  sysindexes
           where  id    = object_id('"Organizacija potrosnih resursa"')
            and   name  = 'Resurs pripada_FK'
            and   indid > 0
            and   indid < 255)
   drop index "Organizacija potrosnih resursa"."Resurs pripada_FK"
go

if exists (select 1
            from  sysindexes
           where  id    = object_id('"Organizacija potrosnih resursa"')
            and   name  = 'Organizaciona jedinica sadri_FK'
            and   indid > 0
            and   indid < 255)
   drop index "Organizacija potrosnih resursa"."Organizaciona jedinica sadri_FK"
go

if exists (select 1
            from  sysobjects
           where  id = object_id('"Organizacija potrosnih resursa"')
            and   type = 'U')
   drop table "Organizacija potrosnih resursa"
go

if exists (select 1
            from  sysindexes
           where  id    = object_id('"Organizacija trajnih resursa"')
            and   name  = 'Resurs pridruen_FK'
            and   indid > 0
            and   indid < 255)
   drop index "Organizacija trajnih resursa"."Resurs pridruen_FK"
go

if exists (select 1
            from  sysindexes
           where  id    = object_id('"Organizacija trajnih resursa"')
            and   name  = 'Organizaciona jedinica posjeduje_FK'
            and   indid > 0
            and   indid < 255)
   drop index "Organizacija trajnih resursa"."Organizaciona jedinica posjeduje_FK"
go

if exists (select 1
            from  sysobjects
           where  id = object_id('"Organizacija trajnih resursa"')
            and   type = 'U')
   drop table "Organizacija trajnih resursa"
go

if exists (select 1
            from  sysindexes
           where  id    = object_id('"Organizaciona jedinica"')
            and   name  = 'Unutrašnja organizacija_FK'
            and   indid > 0
            and   indid < 255)
   drop index "Organizaciona jedinica"."Unutrašnja organizacija_FK"
go

if exists (select 1
            from  sysindexes
           where  id    = object_id('"Organizaciona jedinica"')
            and   name  = 'Tipizacija organizacione jedinice_FK'
            and   indid > 0
            and   indid < 255)
   drop index "Organizaciona jedinica"."Tipizacija organizacione jedinice_FK"
go

if exists (select 1
            from  sysindexes
           where  id    = object_id('"Organizaciona jedinica"')
            and   name  = 'Sjedište organizacione jedinice_FK'
            and   indid > 0
            and   indid < 255)
   drop index "Organizaciona jedinica"."Sjedište organizacione jedinice_FK"
go

if exists (select 1
            from  sysobjects
           where  id = object_id('"Organizaciona jedinica"')
            and   type = 'U')
   drop table "Organizaciona jedinica"
go

if exists (select 1
            from  sysindexes
           where  id    = object_id('"Personalna restrikcija"')
            and   name  = 'Personalna restrikcija tabela_FK'
            and   indid > 0
            and   indid < 255)
   drop index "Personalna restrikcija"."Personalna restrikcija tabela_FK"
go

if exists (select 1
            from  sysindexes
           where  id    = object_id('"Personalna restrikcija"')
            and   name  = 'Personalna restrikcija atributa_FK'
            and   indid > 0
            and   indid < 255)
   drop index "Personalna restrikcija"."Personalna restrikcija atributa_FK"
go

if exists (select 1
            from  sysindexes
           where  id    = object_id('"Personalna restrikcija"')
            and   name  = 'Personalna restrikcija2_FK'
            and   indid > 0
            and   indid < 255)
   drop index "Personalna restrikcija"."Personalna restrikcija2_FK"
go

if exists (select 1
            from  sysobjects
           where  id = object_id('"Personalna restrikcija"')
            and   type = 'U')
   drop table "Personalna restrikcija"
go

if exists (select 1
            from  sysindexes
           where  id    = object_id('"Podaci o obrazovanju"')
            and   name  = 'Tipizacija školske sprema_FK'
            and   indid > 0
            and   indid < 255)
   drop index "Podaci o obrazovanju"."Tipizacija školske sprema_FK"
go

if exists (select 1
            from  sysindexes
           where  id    = object_id('"Podaci o obrazovanju"')
            and   name  = 'Tipizacija zvanja_FK'
            and   indid > 0
            and   indid < 255)
   drop index "Podaci o obrazovanju"."Tipizacija zvanja_FK"
go

if exists (select 1
            from  sysindexes
           where  id    = object_id('"Podaci o obrazovanju"')
            and   name  = 'Podaci o obrazovanju_FK'
            and   indid > 0
            and   indid < 255)
   drop index "Podaci o obrazovanju"."Podaci o obrazovanju_FK"
go

if exists (select 1
            from  sysindexes
           where  id    = object_id('"Podaci o obrazovanju"')
            and   name  = 'Obrazovna ustanova_FK'
            and   indid > 0
            and   indid < 255)
   drop index "Podaci o obrazovanju"."Obrazovna ustanova_FK"
go

if exists (select 1
            from  sysobjects
           where  id = object_id('"Podaci o obrazovanju"')
            and   type = 'U')
   drop table "Podaci o obrazovanju"
go

if exists (select 1
            from  sysindexes
           where  id    = object_id('"Poslovni saradnik"')
            and   name  = 'Tipizacija poslovnog saradnika_FK'
            and   indid > 0
            and   indid < 255)
   drop index "Poslovni saradnik"."Tipizacija poslovnog saradnika_FK"
go

if exists (select 1
            from  sysobjects
           where  id = object_id('"Poslovni saradnik"')
            and   type = 'U')
   drop table "Poslovni saradnik"
go

if exists (select 1
            from  sysindexes
           where  id    = object_id('"Poslovni sistem"')
            and   name  = 'Tipizacija poslovnog sistema_FK'
            and   indid > 0
            and   indid < 255)
   drop index "Poslovni sistem"."Tipizacija poslovnog sistema_FK"
go

if exists (select 1
            from  sysindexes
           where  id    = object_id('"Poslovni sistem"')
            and   name  = 'Sjedište poslovnog sistema_FK'
            and   indid > 0
            and   indid < 255)
   drop index "Poslovni sistem"."Sjedište poslovnog sistema_FK"
go

if exists (select 1
            from  sysindexes
           where  id    = object_id('"Poslovni sistem"')
            and   name  = 'Pravni sljedbenik_FK'
            and   indid > 0
            and   indid < 255)
   drop index "Poslovni sistem"."Pravni sljedbenik_FK"
go

if exists (select 1
            from  sysindexes
           where  id    = object_id('"Poslovni sistem"')
            and   name  = 'Drava poslovnog sistema_FK'
            and   indid > 0
            and   indid < 255)
   drop index "Poslovni sistem"."Drava poslovnog sistema_FK"
go

if exists (select 1
            from  sysobjects
           where  id = object_id('"Poslovni sistem"')
            and   type = 'U')
   drop table "Poslovni sistem"
go

if exists (select 1
            from  sysindexes
           where  id    = object_id('"Potrebna školska sprema"')
            and   name  = 'Školska sprema za radno mjesto_FK'
            and   indid > 0
            and   indid < 255)
   drop index "Potrebna školska sprema"."Školska sprema za radno mjesto_FK"
go

if exists (select 1
            from  sysindexes
           where  id    = object_id('"Potrebna školska sprema"')
            and   name  = 'Potrebna školska sprema_FK'
            and   indid > 0
            and   indid < 255)
   drop index "Potrebna školska sprema"."Potrebna školska sprema_FK"
go

if exists (select 1
            from  sysobjects
           where  id = object_id('"Potrebna školska sprema"')
            and   type = 'U')
   drop table "Potrebna školska sprema"
go

if exists (select 1
            from  sysindexes
           where  id    = object_id('"Potrebne spreme"')
            and   name  = 'Potrebne spreme2_FK'
            and   indid > 0
            and   indid < 255)
   drop index "Potrebne spreme"."Potrebne spreme2_FK"
go

if exists (select 1
            from  sysindexes
           where  id    = object_id('"Potrebne spreme"')
            and   name  = 'Potrebne spreme_FK'
            and   indid > 0
            and   indid < 255)
   drop index "Potrebne spreme"."Potrebne spreme_FK"
go

if exists (select 1
            from  sysobjects
           where  id = object_id('"Potrebne spreme"')
            and   type = 'U')
   drop table "Potrebne spreme"
go

if exists (select 1
            from  sysindexes
           where  id    = object_id('"Potrosnja resursa"')
            and   name  = 'Potrosnja resursa_FK'
            and   indid > 0
            and   indid < 255)
   drop index "Potrosnja resursa"."Potrosnja resursa_FK"
go

if exists (select 1
            from  sysobjects
           where  id = object_id('"Potrosnja resursa"')
            and   type = 'U')
   drop table "Potrosnja resursa"
go

if exists (select 1
            from  sysindexes
           where  id    = object_id('"Potrošni materijalni resurs"')
            and   name  = 'Tipizacija potrosnog resursa_FK'
            and   indid > 0
            and   indid < 255)
   drop index "Potrošni materijalni resurs"."Tipizacija potrosnog resursa_FK"
go

if exists (select 1
            from  sysindexes
           where  id    = object_id('"Potrošni materijalni resurs"')
            and   name  = 'Resurs pripada sistemu_FK'
            and   indid > 0
            and   indid < 255)
   drop index "Potrošni materijalni resurs"."Resurs pripada sistemu_FK"
go

if exists (select 1
            from  sysindexes
           where  id    = object_id('"Potrošni materijalni resurs"')
            and   name  = 'Nabavljen potrosni resurs_FK'
            and   indid > 0
            and   indid < 255)
   drop index "Potrošni materijalni resurs"."Nabavljen potrosni resurs_FK"
go

if exists (select 1
            from  sysobjects
           where  id = object_id('"Potrošni materijalni resurs"')
            and   type = 'U')
   drop table "Potrošni materijalni resurs"
go

if exists (select 1
            from  sysindexes
           where  id    = object_id('"Povezana sa"')
            and   name  = 'Povezana tabela_FK'
            and   indid > 0
            and   indid < 255)
   drop index "Povezana sa"."Povezana tabela_FK"
go

if exists (select 1
            from  sysindexes
           where  id    = object_id('"Povezana sa"')
            and   name  = 'Tabela_FK'
            and   indid > 0
            and   indid < 255)
   drop index "Povezana sa".Tabela_FK
go

if exists (select 1
            from  sysobjects
           where  id = object_id('"Povezana sa"')
            and   type = 'U')
   drop table "Povezana sa"
go

if exists (select 1
            from  sysindexes
           where  id    = object_id('"Pravni nasljednik"')
            and   name  = 'Nasljedena drava_FK'
            and   indid > 0
            and   indid < 255)
   drop index "Pravni nasljednik"."Nasljedena drava_FK"
go

if exists (select 1
            from  sysindexes
           where  id    = object_id('"Pravni nasljednik"')
            and   name  = 'Drava pravni nasljednik_FK'
            and   indid > 0
            and   indid < 255)
   drop index "Pravni nasljednik"."Drava pravni nasljednik_FK"
go

if exists (select 1
            from  sysobjects
           where  id = object_id('"Pravni nasljednik"')
            and   type = 'U')
   drop table "Pravni nasljednik"
go

if exists (select 1
            from  sysindexes
           where  id    = object_id('"Pravo na podsistem"')
            and   name  = 'Rola obuhvata sistem_FK'
            and   indid > 0
            and   indid < 255)
   drop index "Pravo na podsistem"."Rola obuhvata sistem_FK"
go

if exists (select 1
            from  sysindexes
           where  id    = object_id('"Pravo na podsistem"')
            and   name  = 'Sistem pripada roli_FK'
            and   indid > 0
            and   indid < 255)
   drop index "Pravo na podsistem"."Sistem pripada roli_FK"
go

if exists (select 1
            from  sysobjects
           where  id = object_id('"Pravo na podsistem"')
            and   type = 'U')
   drop table "Pravo na podsistem"
go

if exists (select 1
            from  sysindexes
           where  id    = object_id('"Predefinisane role radnih mjesta"')
            and   name  = 'Predefinisane role radnih mjesta2_FK'
            and   indid > 0
            and   indid < 255)
   drop index "Predefinisane role radnih mjesta"."Predefinisane role radnih mjesta2_FK"
go

if exists (select 1
            from  sysindexes
           where  id    = object_id('"Predefinisane role radnih mjesta"')
            and   name  = 'Predefinisane role radnih mjesta_FK'
            and   indid > 0
            and   indid < 255)
   drop index "Predefinisane role radnih mjesta"."Predefinisane role radnih mjesta_FK"
go

if exists (select 1
            from  sysobjects
           where  id = object_id('"Predefinisane role radnih mjesta"')
            and   type = 'U')
   drop table "Predefinisane role radnih mjesta"
go

if exists (select 1
            from  sysindexes
           where  id    = object_id('"Pripada roli"')
            and   name  = 'Svrstan u grupu_FK'
            and   indid > 0
            and   indid < 255)
   drop index "Pripada roli"."Svrstan u grupu_FK"
go

if exists (select 1
            from  sysindexes
           where  id    = object_id('"Pripada roli"')
            and   name  = 'Ko je u grupi_FK'
            and   indid > 0
            and   indid < 255)
   drop index "Pripada roli"."Ko je u grupi_FK"
go

if exists (select 1
            from  sysobjects
           where  id = object_id('"Pripada roli"')
            and   type = 'U')
   drop table "Pripada roli"
go

if exists (select 1
            from  sysindexes
           where  id    = object_id('Prodaja')
            and   name  = 'Zaposleni izvrsio prodaju_FK'
            and   indid > 0
            and   indid < 255)
   drop index Prodaja."Zaposleni izvrsio prodaju_FK"
go

if exists (select 1
            from  sysindexes
           where  id    = object_id('Prodaja')
            and   name  = 'Prodaja poslovnom saradniku_FK'
            and   indid > 0
            and   indid < 255)
   drop index Prodaja."Prodaja poslovnom saradniku_FK"
go

if exists (select 1
            from  sysindexes
           where  id    = object_id('Prodaja')
            and   name  = 'Izvrsena metoda placanja_FK'
            and   indid > 0
            and   indid < 255)
   drop index Prodaja."Izvrsena metoda placanja_FK"
go

if exists (select 1
            from  sysobjects
           where  id = object_id('Prodaja')
            and   type = 'U')
   drop table Prodaja
go

if exists (select 1
            from  sysindexes
           where  id    = object_id('"Radna mjesta u organizacionoj jedinici"')
            and   name  = 'Radno mjesto unutar organizacione jedinice_FK'
            and   indid > 0
            and   indid < 255)
   drop index "Radna mjesta u organizacionoj jedinici"."Radno mjesto unutar organizacione jedinice_FK"
go

if exists (select 1
            from  sysindexes
           where  id    = object_id('"Radna mjesta u organizacionoj jedinici"')
            and   name  = 'Organizaciona jedinica sadri radno mjesto_FK'
            and   indid > 0
            and   indid < 255)
   drop index "Radna mjesta u organizacionoj jedinici"."Organizaciona jedinica sadri radno mjesto_FK"
go

if exists (select 1
            from  sysobjects
           where  id = object_id('"Radna mjesta u organizacionoj jedinici"')
            and   type = 'U')
   drop table "Radna mjesta u organizacionoj jedinici"
go

if exists (select 1
            from  sysindexes
           where  id    = object_id('"Raspored backupa"')
            and   name  = 'Ucestalost backupa_FK'
            and   indid > 0
            and   indid < 255)
   drop index "Raspored backupa"."Ucestalost backupa_FK"
go

if exists (select 1
            from  sysobjects
           where  id = object_id('"Raspored backupa"')
            and   type = 'U')
   drop table "Raspored backupa"
go

if exists (select 1
            from  sysindexes
           where  id    = object_id('"Raspored na radna mjesta"')
            and   name  = 'Tipizacija radnog odnosa_FK'
            and   indid > 0
            and   indid < 255)
   drop index "Raspored na radna mjesta"."Tipizacija radnog odnosa_FK"
go

if exists (select 1
            from  sysindexes
           where  id    = object_id('"Raspored na radna mjesta"')
            and   name  = 'Raspored zaposlenog_FK'
            and   indid > 0
            and   indid < 255)
   drop index "Raspored na radna mjesta"."Raspored zaposlenog_FK"
go

if exists (select 1
            from  sysindexes
           where  id    = object_id('"Raspored na radna mjesta"')
            and   name  = 'Raspored zaposlenih_FK'
            and   indid > 0
            and   indid < 255)
   drop index "Raspored na radna mjesta"."Raspored zaposlenih_FK"
go

if exists (select 1
            from  sysindexes
           where  id    = object_id('"Raspored na radna mjesta"')
            and   name  = 'Kadrovi u organizacionoj jedinici_FK'
            and   indid > 0
            and   indid < 255)
   drop index "Raspored na radna mjesta"."Kadrovi u organizacionoj jedinici_FK"
go

if exists (select 1
            from  sysobjects
           where  id = object_id('"Raspored na radna mjesta"')
            and   type = 'U')
   drop table "Raspored na radna mjesta"
go

if exists (select 1
            from  sysobjects
           where  id = object_id('Recept')
            and   type = 'U')
   drop table Recept
go

if exists (select 1
            from  sysindexes
           where  id    = object_id('Region')
            and   name  = 'Administrativno sjedište_FK'
            and   indid > 0
            and   indid < 255)
   drop index Region."Administrativno sjedište_FK"
go

if exists (select 1
            from  sysindexes
           where  id    = object_id('Region')
            and   name  = 'Maticna drava_FK'
            and   indid > 0
            and   indid < 255)
   drop index Region."Maticna drava_FK"
go

if exists (select 1
            from  sysindexes
           where  id    = object_id('Region')
            and   name  = 'Tipizacija regiona_FK'
            and   indid > 0
            and   indid < 255)
   drop index Region."Tipizacija regiona_FK"
go

if exists (select 1
            from  sysobjects
           where  id = object_id('Region')
            and   type = 'U')
   drop table Region
go

if exists (select 1
            from  sysindexes
           where  id    = object_id('"Registar zaposlenih"')
            and   name  = 'Zapošljava_FK'
            and   indid > 0
            and   indid < 255)
   drop index "Registar zaposlenih".Zapošljava_FK
go

if exists (select 1
            from  sysobjects
           where  id = object_id('"Registar zaposlenih"')
            and   type = 'U')
   drop table "Registar zaposlenih"
go

if exists (select 1
            from  sysindexes
           where  id    = object_id('"Restrikcija atributa"')
            and   name  = 'Rola obuhvata akcije_FK'
            and   indid > 0
            and   indid < 255)
   drop index "Restrikcija atributa"."Rola obuhvata akcije_FK"
go

if exists (select 1
            from  sysindexes
           where  id    = object_id('"Restrikcija atributa"')
            and   name  = 'Restrikcija atributa2_FK'
            and   indid > 0
            and   indid < 255)
   drop index "Restrikcija atributa"."Restrikcija atributa2_FK"
go

if exists (select 1
            from  sysobjects
           where  id = object_id('"Restrikcija atributa"')
            and   type = 'U')
   drop table "Restrikcija atributa"
go

if exists (select 1
            from  sysindexes
           where  id    = object_id('"Restrikcija nad tabelama"')
            and   name  = 'Restrikcija nad tabelama2_FK'
            and   indid > 0
            and   indid < 255)
   drop index "Restrikcija nad tabelama"."Restrikcija nad tabelama2_FK"
go

if exists (select 1
            from  sysindexes
           where  id    = object_id('"Restrikcija nad tabelama"')
            and   name  = 'Rola obuhvata tabele_FK'
            and   indid > 0
            and   indid < 255)
   drop index "Restrikcija nad tabelama"."Rola obuhvata tabele_FK"
go

if exists (select 1
            from  sysobjects
           where  id = object_id('"Restrikcija nad tabelama"')
            and   type = 'U')
   drop table "Restrikcija nad tabelama"
go

if exists (select 1
            from  sysindexes
           where  id    = object_id('Rola')
            and   name  = 'Role poslovnog sistema_FK'
            and   indid > 0
            and   indid < 255)
   drop index Rola."Role poslovnog sistema_FK"
go

if exists (select 1
            from  sysobjects
           where  id = object_id('Rola')
            and   type = 'U')
   drop table Rola
go

if exists (select 1
            from  sysindexes
           where  id    = object_id('"Sadri atribute"')
            and   name  = 'Sadri atribute2_FK'
            and   indid > 0
            and   indid < 255)
   drop index "Sadri atribute"."Sadri atribute2_FK"
go

if exists (select 1
            from  sysindexes
           where  id    = object_id('"Sadri atribute"')
            and   name  = 'Pripadaju tabeli_FK'
            and   indid > 0
            and   indid < 255)
   drop index "Sadri atribute"."Pripadaju tabeli_FK"
go

if exists (select 1
            from  sysobjects
           where  id = object_id('"Sadri atribute"')
            and   type = 'U')
   drop table "Sadri atribute"
go

if exists (select 1
            from  sysindexes
           where  id    = object_id('"Sadri podsisteme"')
            and   name  = 'Podsistem_FK'
            and   indid > 0
            and   indid < 255)
   drop index "Sadri podsisteme".Podsistem_FK
go

if exists (select 1
            from  sysindexes
           where  id    = object_id('"Sadri podsisteme"')
            and   name  = 'Sistem_FK'
            and   indid > 0
            and   indid < 255)
   drop index "Sadri podsisteme".Sistem_FK
go

if exists (select 1
            from  sysobjects
           where  id = object_id('"Sadri podsisteme"')
            and   type = 'U')
   drop table "Sadri podsisteme"
go

if exists (select 1
            from  sysindexes
           where  id    = object_id('"Sadri tabele"')
            and   name  = 'Pripadaju podsistemu_FK'
            and   indid > 0
            and   indid < 255)
   drop index "Sadri tabele"."Pripadaju podsistemu_FK"
go

if exists (select 1
            from  sysindexes
           where  id    = object_id('"Sadri tabele"')
            and   name  = 'Sadri tabele2_FK'
            and   indid > 0
            and   indid < 255)
   drop index "Sadri tabele"."Sadri tabele2_FK"
go

if exists (select 1
            from  sysobjects
           where  id = object_id('"Sadri tabele"')
            and   type = 'U')
   drop table "Sadri tabele"
go

if exists (select 1
            from  sysindexes
           where  id    = object_id('"Sastav drava"')
            and   name  = 'Drava clanica_FK'
            and   indid > 0
            and   indid < 255)
   drop index "Sastav drava"."Drava clanica_FK"
go

if exists (select 1
            from  sysindexes
           where  id    = object_id('"Sastav drava"')
            and   name  = 'Sloena drava_FK'
            and   indid > 0
            and   indid < 255)
   drop index "Sastav drava"."Sloena drava_FK"
go

if exists (select 1
            from  sysobjects
           where  id = object_id('"Sastav drava"')
            and   type = 'U')
   drop table "Sastav drava"
go

if exists (select 1
            from  sysindexes
           where  id    = object_id('"Sastav regiona"')
            and   name  = 'Sastavljeni region_FK'
            and   indid > 0
            and   indid < 255)
   drop index "Sastav regiona"."Sastavljeni region_FK"
go

if exists (select 1
            from  sysindexes
           where  id    = object_id('"Sastav regiona"')
            and   name  = 'Region u sastavu_FK'
            and   indid > 0
            and   indid < 255)
   drop index "Sastav regiona"."Region u sastavu_FK"
go

if exists (select 1
            from  sysobjects
           where  id = object_id('"Sastav regiona"')
            and   type = 'U')
   drop table "Sastav regiona"
go

if exists (select 1
            from  sysindexes
           where  id    = object_id('"Sistem ili podsistem"')
            and   name  = 'Resursi poslovnog sistema3_FK'
            and   indid > 0
            and   indid < 255)
   drop index "Sistem ili podsistem"."Resursi poslovnog sistema3_FK"
go

if exists (select 1
            from  sysobjects
           where  id = object_id('"Sistem ili podsistem"')
            and   type = 'U')
   drop table "Sistem ili podsistem"
go

if exists (select 1
            from  sysindexes
           where  id    = object_id('Sistematizacija')
            and   name  = 'Sistematizacija sistema_FK'
            and   indid > 0
            and   indid < 255)
   drop index Sistematizacija."Sistematizacija sistema_FK"
go

if exists (select 1
            from  sysobjects
           where  id = object_id('Sistematizacija')
            and   type = 'U')
   drop table Sistematizacija
go

if exists (select 1
            from  sysindexes
           where  id    = object_id('"Sloena organizaciona jedinica"')
            and   name  = 'Maticna organizaciona jedinica_FK'
            and   indid > 0
            and   indid < 255)
   drop index "Sloena organizaciona jedinica"."Maticna organizaciona jedinica_FK"
go

if exists (select 1
            from  sysindexes
           where  id    = object_id('"Sloena organizaciona jedinica"')
            and   name  = 'Organizaciona jedinica u sastavu_FK'
            and   indid > 0
            and   indid < 255)
   drop index "Sloena organizaciona jedinica"."Organizaciona jedinica u sastavu_FK"
go

if exists (select 1
            from  sysobjects
           where  id = object_id('"Sloena organizaciona jedinica"')
            and   type = 'U')
   drop table "Sloena organizaciona jedinica"
go

if exists (select 1
            from  sysindexes
           where  id    = object_id('"Sloeni poslovni sistem"')
            and   name  = 'Tipizacija sloenog poslovnog sistema_FK'
            and   indid > 0
            and   indid < 255)
   drop index "Sloeni poslovni sistem"."Tipizacija sloenog poslovnog sistema_FK"
go

if exists (select 1
            from  sysindexes
           where  id    = object_id('"Sloeni poslovni sistem"')
            and   name  = 'Sistem u sastavu_FK'
            and   indid > 0
            and   indid < 255)
   drop index "Sloeni poslovni sistem"."Sistem u sastavu_FK"
go

if exists (select 1
            from  sysindexes
           where  id    = object_id('"Sloeni poslovni sistem"')
            and   name  = 'Maticni poslovni sistem_FK'
            and   indid > 0
            and   indid < 255)
   drop index "Sloeni poslovni sistem"."Maticni poslovni sistem_FK"
go

if exists (select 1
            from  sysobjects
           where  id = object_id('"Sloeni poslovni sistem"')
            and   type = 'U')
   drop table "Sloeni poslovni sistem"
go

if exists (select 1
            from  sysobjects
           where  id = object_id('"Status backupa"')
            and   type = 'U')
   drop table "Status backupa"
go

if exists (select 1
            from  sysobjects
           where  id = object_id('"Status nabavke"')
            and   type = 'U')
   drop table "Status nabavke"
go

if exists (select 1
            from  sysobjects
           where  id = object_id('"Status nabavke lijeka"')
            and   type = 'U')
   drop table "Status nabavke lijeka"
go

if exists (select 1
            from  sysobjects
           where  id = object_id('"Status ugovora"')
            and   type = 'U')
   drop table "Status ugovora"
go

if exists (select 1
            from  sysindexes
           where  id    = object_id('"Stavka maloprodaje"')
            and   name  = 'Prodaja u poslovnici ima stavke_FK'
            and   indid > 0
            and   indid < 255)
   drop index "Stavka maloprodaje"."Prodaja u poslovnici ima stavke_FK"
go

if exists (select 1
            from  sysindexes
           where  id    = object_id('"Stavka maloprodaje"')
            and   name  = 'Lijek u prodaji u poslovnici_FK'
            and   indid > 0
            and   indid < 255)
   drop index "Stavka maloprodaje"."Lijek u prodaji u poslovnici_FK"
go

if exists (select 1
            from  sysobjects
           where  id = object_id('"Stavka maloprodaje"')
            and   type = 'U')
   drop table "Stavka maloprodaje"
go

if exists (select 1
            from  sysindexes
           where  id    = object_id('"Stavka nabavke iz centralnog skladista"')
            and   name  = 'Nabavka u poslovnicu iz centralnog skladista ima stavke_FK'
            and   indid > 0
            and   indid < 255)
   drop index "Stavka nabavke iz centralnog skladista"."Nabavka u poslovnicu iz centralnog skladista ima stavke_FK"
go

if exists (select 1
            from  sysindexes
           where  id    = object_id('"Stavka nabavke iz centralnog skladista"')
            and   name  = 'Lijek u nabavci iz centralnog skladista_FK'
            and   indid > 0
            and   indid < 255)
   drop index "Stavka nabavke iz centralnog skladista"."Lijek u nabavci iz centralnog skladista_FK"
go

if exists (select 1
            from  sysobjects
           where  id = object_id('"Stavka nabavke iz centralnog skladista"')
            and   type = 'U')
   drop table "Stavka nabavke iz centralnog skladista"
go

if exists (select 1
            from  sysindexes
           where  id    = object_id('"Stavka nabavke iz poslovnice"')
            and   name  = 'Nabavka u poslovnicu iz druge poslovnice ima stavke_FK'
            and   indid > 0
            and   indid < 255)
   drop index "Stavka nabavke iz poslovnice"."Nabavka u poslovnicu iz druge poslovnice ima stavke_FK"
go

if exists (select 1
            from  sysindexes
           where  id    = object_id('"Stavka nabavke iz poslovnice"')
            and   name  = 'Lijek u nabavci iz poslovnice_FK'
            and   indid > 0
            and   indid < 255)
   drop index "Stavka nabavke iz poslovnice"."Lijek u nabavci iz poslovnice_FK"
go

if exists (select 1
            from  sysobjects
           where  id = object_id('"Stavka nabavke iz poslovnice"')
            and   type = 'U')
   drop table "Stavka nabavke iz poslovnice"
go

if exists (select 1
            from  sysindexes
           where  id    = object_id('"Stavka nabavke od poslovnog saradnika"')
            and   name  = 'Nabavka u centralno skladiste od poslovnog saradnika_FK'
            and   indid > 0
            and   indid < 255)
   drop index "Stavka nabavke od poslovnog saradnika"."Nabavka u centralno skladiste od poslovnog saradnika_FK"
go

if exists (select 1
            from  sysindexes
           where  id    = object_id('"Stavka nabavke od poslovnog saradnika"')
            and   name  = 'Lijek u nabavci od poslovnog saradnika_FK'
            and   indid > 0
            and   indid < 255)
   drop index "Stavka nabavke od poslovnog saradnika"."Lijek u nabavci od poslovnog saradnika_FK"
go

if exists (select 1
            from  sysobjects
           where  id = object_id('"Stavka nabavke od poslovnog saradnika"')
            and   type = 'U')
   drop table "Stavka nabavke od poslovnog saradnika"
go

if exists (select 1
            from  sysindexes
           where  id    = object_id('"Stavka veleprodaje"')
            and   name  = 'Prodaja iz centralnog skladista ima stavke_FK'
            and   indid > 0
            and   indid < 255)
   drop index "Stavka veleprodaje"."Prodaja iz centralnog skladista ima stavke_FK"
go

if exists (select 1
            from  sysindexes
           where  id    = object_id('"Stavka veleprodaje"')
            and   name  = 'Lijek u prodaji iz centralnog skladista_FK'
            and   indid > 0
            and   indid < 255)
   drop index "Stavka veleprodaje"."Lijek u prodaji iz centralnog skladista_FK"
go

if exists (select 1
            from  sysobjects
           where  id = object_id('"Stavka veleprodaje"')
            and   type = 'U')
   drop table "Stavka veleprodaje"
go

if exists (select 1
            from  sysindexes
           where  id    = object_id('"Struktura atributa"')
            and   name  = 'Atribut_FK'
            and   indid > 0
            and   indid < 255)
   drop index "Struktura atributa".Atribut_FK
go

if exists (select 1
            from  sysindexes
           where  id    = object_id('"Struktura atributa"')
            and   name  = 'Sadrani atribut_FK'
            and   indid > 0
            and   indid < 255)
   drop index "Struktura atributa"."Sadrani atribut_FK"
go

if exists (select 1
            from  sysobjects
           where  id = object_id('"Struktura atributa"')
            and   type = 'U')
   drop table "Struktura atributa"
go

if exists (select 1
            from  sysindexes
           where  id    = object_id('Tabela')
            and   name  = 'Resursi poslovnog sistema_FK'
            and   indid > 0
            and   indid < 255)
   drop index Tabela."Resursi poslovnog sistema_FK"
go

if exists (select 1
            from  sysobjects
           where  id = object_id('Tabela')
            and   type = 'U')
   drop table Tabela
go

if exists (select 1
            from  sysobjects
           where  id = object_id('"Tip backupa"')
            and   type = 'U')
   drop table "Tip backupa"
go

if exists (select 1
            from  sysobjects
           where  id = object_id('"Tip dogadjaja"')
            and   type = 'U')
   drop table "Tip dogadjaja"
go

if exists (select 1
            from  sysobjects
           where  id = object_id('"Tip izvještaja"')
            and   type = 'U')
   drop table "Tip izvještaja"
go

if exists (select 1
            from  sysobjects
           where  id = object_id('"Tip lijeka"')
            and   type = 'U')
   drop table "Tip lijeka"
go

if exists (select 1
            from  sysobjects
           where  id = object_id('"Tip organizacione jedinice"')
            and   type = 'U')
   drop table "Tip organizacione jedinice"
go

if exists (select 1
            from  sysobjects
           where  id = object_id('"Tip poslovnog saradnika"')
            and   type = 'U')
   drop table "Tip poslovnog saradnika"
go

if exists (select 1
            from  sysobjects
           where  id = object_id('"Tip poslovnog sistema"')
            and   type = 'U')
   drop table "Tip poslovnog sistema"
go

if exists (select 1
            from  sysobjects
           where  id = object_id('"Tip potrosnog materijalnog resursa"')
            and   type = 'U')
   drop table "Tip potrosnog materijalnog resursa"
go

if exists (select 1
            from  sysobjects
           where  id = object_id('"Tip regiona"')
            and   type = 'U')
   drop table "Tip regiona"
go

if exists (select 1
            from  sysobjects
           where  id = object_id('"Tip sloenog poslovnog sistema"')
            and   type = 'U')
   drop table "Tip sloenog poslovnog sistema"
go

if exists (select 1
            from  sysobjects
           where  id = object_id('"Tip trajnog resursa"')
            and   type = 'U')
   drop table "Tip trajnog resursa"
go

if exists (select 1
            from  sysobjects
           where  id = object_id('"Tip ugovora"')
            and   type = 'U')
   drop table "Tip ugovora"
go

if exists (select 1
            from  sysindexes
           where  id    = object_id('"Trajni materijalni resurs"')
            and   name  = 'Tipizacija materijalnog resursa_FK'
            and   indid > 0
            and   indid < 255)
   drop index "Trajni materijalni resurs"."Tipizacija materijalnog resursa_FK"
go

if exists (select 1
            from  sysindexes
           where  id    = object_id('"Trajni materijalni resurs"')
            and   name  = 'Resurs pridruen sistemu_FK'
            and   indid > 0
            and   indid < 255)
   drop index "Trajni materijalni resurs"."Resurs pridruen sistemu_FK"
go

if exists (select 1
            from  sysindexes
           where  id    = object_id('"Trajni materijalni resurs"')
            and   name  = 'Resurs dobijen nabavkom_FK'
            and   indid > 0
            and   indid < 255)
   drop index "Trajni materijalni resurs"."Resurs dobijen nabavkom_FK"
go

if exists (select 1
            from  sysobjects
           where  id = object_id('"Trajni materijalni resurs"')
            and   type = 'U')
   drop table "Trajni materijalni resurs"
go

if exists (select 1
            from  sysobjects
           where  id = object_id('"Ucestalost backupa"')
            and   type = 'U')
   drop table "Ucestalost backupa"
go

if exists (select 1
            from  sysindexes
           where  id    = object_id('Ugovor')
            and   name  = 'Tipizacija ugovora_FK'
            and   indid > 0
            and   indid < 255)
   drop index Ugovor."Tipizacija ugovora_FK"
go

if exists (select 1
            from  sysindexes
           where  id    = object_id('Ugovor')
            and   name  = 'Status ugovora_FK'
            and   indid > 0
            and   indid < 255)
   drop index Ugovor."Status ugovora_FK"
go

if exists (select 1
            from  sysindexes
           where  id    = object_id('Ugovor')
            and   name  = 'Potpisuje ugovor_FK'
            and   indid > 0
            and   indid < 255)
   drop index Ugovor."Potpisuje ugovor_FK"
go

if exists (select 1
            from  sysindexes
           where  id    = object_id('Ugovor')
            and   name  = 'Odgovoran za_FK'
            and   indid > 0
            and   indid < 255)
   drop index Ugovor."Odgovoran za_FK"
go

if exists (select 1
            from  sysobjects
           where  id = object_id('Ugovor')
            and   type = 'U')
   drop table Ugovor
go

if exists (select 1
            from  sysobjects
           where  id = object_id('"Vrsta radnog odnosa"')
            and   type = 'U')
   drop table "Vrsta radnog odnosa"
go

if exists (select 1
            from  sysindexes
           where  id    = object_id('"Školska sprema"')
            and   name  = 'Koje školske spreme_FK'
            and   indid > 0
            and   indid < 255)
   drop index "Školska sprema"."Koje školske spreme_FK"
go

if exists (select 1
            from  sysobjects
           where  id = object_id('"Školska sprema"')
            and   type = 'U')
   drop table "Školska sprema"
go

/*==============================================================*/
/* Table: "Adresni podaci"                                      */
/*==============================================================*/
create table "Adresni podaci" (
   "Reg_Oznaka drzave"  char(3)              not null,
   Identifikator        bigint               not null,
   Zaposleni            int                  not null,
   Tip                  char(1)              not null default 'P'
      constraint CKC_TIP_ADRESNI check (Tip in ('P','L')),
   "Redni broj"         smallint             not null,
   "Oznaka drzave"      char(3)              not null,
   Mjesto               int                  not null,
   "Drava poslodavca"  char(3)              null,
   Poslodavac           bigint               null,
   Ulica                varchar(120)         null,
   Broj                 varchar(8)           null,
   "Fiksni telefon"     varchar(20)          null,
   "Mobilni telefon"    varchar(20)          null,
   email                varchar(60)          null,
   www                  varchar(120)         null,
   constraint "PK_ADRESNI PODACI" primary key ("Reg_Oznaka drzave", Identifikator, Zaposleni, "Redni broj", Tip)
)
go

if exists(select 1 from sys.extended_properties p where
      p.major_id = object_id('"Adresni podaci"')
  and p.minor_id = (select c.column_id from sys.columns c where c.object_id = p.major_id and c.name = 'Reg_Oznaka drzave')
)
begin
   declare @CurrentUser sysname
select @CurrentUser = user_name()
execute sp_dropextendedproperty 'MS_Description', 
   'schema', @CurrentUser, 'table', 'Adresni podaci', 'column', 'Reg_Oznaka drzave'

end


select @CurrentUser = user_name()
execute sp_addextendedproperty 'MS_Description', 
   'https://www.nationsonline.org/oneworld/country_code_list.htm',
   'schema', @CurrentUser, 'table', 'Adresni podaci', 'column', 'Reg_Oznaka drzave'
go

if exists(select 1 from sys.extended_properties p where
      p.major_id = object_id('"Adresni podaci"')
  and p.minor_id = (select c.column_id from sys.columns c where c.object_id = p.major_id and c.name = 'Oznaka drzave')
)
begin
   declare @CurrentUser sysname
select @CurrentUser = user_name()
execute sp_dropextendedproperty 'MS_Description', 
   'schema', @CurrentUser, 'table', 'Adresni podaci', 'column', 'Oznaka drzave'

end


select @CurrentUser = user_name()
execute sp_addextendedproperty 'MS_Description', 
   'https://www.nationsonline.org/oneworld/country_code_list.htm',
   'schema', @CurrentUser, 'table', 'Adresni podaci', 'column', 'Oznaka drzave'
go

if exists(select 1 from sys.extended_properties p where
      p.major_id = object_id('"Adresni podaci"')
  and p.minor_id = (select c.column_id from sys.columns c where c.object_id = p.major_id and c.name = 'Drava poslodavca')
)
begin
   declare @CurrentUser sysname
select @CurrentUser = user_name()
execute sp_dropextendedproperty 'MS_Description', 
   'schema', @CurrentUser, 'table', 'Adresni podaci', 'column', 'Drava poslodavca'

end


select @CurrentUser = user_name()
execute sp_addextendedproperty 'MS_Description', 
   'https://www.nationsonline.org/oneworld/country_code_list.htm',
   'schema', @CurrentUser, 'table', 'Adresni podaci', 'column', 'Drava poslodavca'
go

/*==============================================================*/
/* Index: "Kod drugog pravnog lica_FK"                          */
/*==============================================================*/




create nonclustered index "Kod drugog pravnog lica_FK" on "Adresni podaci" ("Drava poslodavca" ASC,
  Poslodavac ASC)
go

/*==============================================================*/
/* Index: "Kontakt podaci_FK"                                   */
/*==============================================================*/




create nonclustered index "Kontakt podaci_FK" on "Adresni podaci" ("Reg_Oznaka drzave" ASC,
  Identifikator ASC,
  Zaposleni ASC)
go

/*==============================================================*/
/* Index: "Mjesto adrese_FK"                                    */
/*==============================================================*/




create nonclustered index "Mjesto adrese_FK" on "Adresni podaci" ("Oznaka drzave" ASC,
  Mjesto ASC)
go

/*==============================================================*/
/* Table: Atribut                                               */
/*==============================================================*/
create table Atribut (
   "Oznaka drzave"      char(3)              not null,
   "Poslovni sistem"    bigint               not null,
   Identifikator        bigint               not null,
   Naziv                varchar(120)         not null,
   Kod                  varchar(30)          not null,
   constraint PK_ATRIBUT primary key ("Oznaka drzave", "Poslovni sistem", Identifikator)
)
go

if exists(select 1 from sys.extended_properties p where
      p.major_id = object_id('Atribut')
  and p.minor_id = (select c.column_id from sys.columns c where c.object_id = p.major_id and c.name = 'Oznaka drzave')
)
begin
   declare @CurrentUser sysname
select @CurrentUser = user_name()
execute sp_dropextendedproperty 'MS_Description', 
   'schema', @CurrentUser, 'table', 'Atribut', 'column', 'Oznaka drzave'

end


select @CurrentUser = user_name()
execute sp_addextendedproperty 'MS_Description', 
   'https://www.nationsonline.org/oneworld/country_code_list.htm',
   'schema', @CurrentUser, 'table', 'Atribut', 'column', 'Oznaka drzave'
go

/*==============================================================*/
/* Index: "Resursi poslovnog sistema2_FK"                       */
/*==============================================================*/




create nonclustered index "Resursi poslovnog sistema2_FK" on Atribut ("Oznaka drzave" ASC,
  "Poslovni sistem" ASC)
go

/*==============================================================*/
/* Table: "Backup datoteka"                                     */
/*==============================================================*/
create table "Backup datoteka" (
   Identifikator        int                  identity,
   "Identifikator backup zadatka" int                  not null,
   "Identifikator lokacije" int                  not null,
   Velicina             float                not null,
   "Datum kreiranja"    datetime             not null,
   constraint "PK_BACKUP DATOTEKA" primary key (Identifikator)
)
go

/*==============================================================*/
/* Index: "Fajlovi generisani u zadatku_FK"                     */
/*==============================================================*/




create nonclustered index "Fajlovi generisani u zadatku_FK" on "Backup datoteka" ("Identifikator backup zadatka" ASC)
go

/*==============================================================*/
/* Index: "Lokacija datoteka_FK"                                */
/*==============================================================*/




create nonclustered index "Lokacija datoteka_FK" on "Backup datoteka" ("Identifikator lokacije" ASC)
go

/*==============================================================*/
/* Table: "Backup zadatak"                                      */
/*==============================================================*/
create table "Backup zadatak" (
   Identifikator        int                  identity,
   "Identifikator statusa backupa" int                  not null,
   "Identifikator tipa backupa" int                  not null,
   "Identifikator rasporeda backupa" int                  not null,
   "Vrijeme pocetka"    datetime             null,
   "Vrijeme zavrsetka"  datetime             null,
   constraint "PK_BACKUP ZADATAK" primary key (Identifikator)
)
go

/*==============================================================*/
/* Index: "Stanje backupa_FK"                                   */
/*==============================================================*/




create nonclustered index "Stanje backupa_FK" on "Backup zadatak" ("Identifikator statusa backupa" ASC)
go

/*==============================================================*/
/* Index: "Tipizacija backupa_FK"                               */
/*==============================================================*/




create nonclustered index "Tipizacija backupa_FK" on "Backup zadatak" ("Identifikator tipa backupa" ASC)
go

/*==============================================================*/
/* Index: "Zadaci u rasporedu_FK"                               */
/*==============================================================*/




create nonclustered index "Zadaci u rasporedu_FK" on "Backup zadatak" ("Identifikator rasporeda backupa" ASC)
go

/*==============================================================*/
/* Table: Drava                                                */
/*==============================================================*/
create table Drava (
   Oznaka               char(3)              not null,
   Naziv                varchar(120)         not null,
   "Datum osnivanja"    datetime             not null,
   "Glavni grad"        int                  null,
   "Dravno uredenje"   char(1)              null,
   "Pozivni broj"       numeric(5)           null,
   Himna                varbinary(Max)       null,
   Grb                  image                null,
   Zastava              image                null,
   constraint PK_DRAVA primary key (Oznaka)
)
go

if exists(select 1 from sys.extended_properties p where
      p.major_id = object_id('Drava')
  and p.minor_id = (select c.column_id from sys.columns c where c.object_id = p.major_id and c.name = 'Oznaka')
)
begin
   declare @CurrentUser sysname
select @CurrentUser = user_name()
execute sp_dropextendedproperty 'MS_Description', 
   'schema', @CurrentUser, 'table', 'Drava', 'column', 'Oznaka'

end


select @CurrentUser = user_name()
execute sp_addextendedproperty 'MS_Description', 
   'https://www.nationsonline.org/oneworld/country_code_list.htm',
   'schema', @CurrentUser, 'table', 'Drava', 'column', 'Oznaka'
go

/*==============================================================*/
/* Index: "Glavni grad_FK"                                      */
/*==============================================================*/




create nonclustered index "Glavni grad_FK" on Drava (Oznaka ASC,
  "Glavni grad" ASC)
go

/*==============================================================*/
/* Index: "Tekuce uredenje_FK"                                  */
/*==============================================================*/




create nonclustered index "Tekuce uredenje_FK" on Drava ("Dravno uredenje" ASC)
go

/*==============================================================*/
/* Table: Dravljanstvo                                         */
/*==============================================================*/
create table Dravljanstvo (
   "Oznaka drzave"      char(3)              not null,
   Identifikator        bigint               not null,
   Zaposleni            int                  not null,
   Dravljanstvo        char(3)              not null,
   constraint PK_DRAVLJANSTVO primary key ("Oznaka drzave", Identifikator, Zaposleni, Dravljanstvo)
)
go

if exists(select 1 from sys.extended_properties p where
      p.major_id = object_id('Dravljanstvo')
  and p.minor_id = (select c.column_id from sys.columns c where c.object_id = p.major_id and c.name = 'Oznaka drzave')
)
begin
   declare @CurrentUser sysname
select @CurrentUser = user_name()
execute sp_dropextendedproperty 'MS_Description', 
   'schema', @CurrentUser, 'table', 'Dravljanstvo', 'column', 'Oznaka drzave'

end


select @CurrentUser = user_name()
execute sp_addextendedproperty 'MS_Description', 
   'https://www.nationsonline.org/oneworld/country_code_list.htm',
   'schema', @CurrentUser, 'table', 'Dravljanstvo', 'column', 'Oznaka drzave'
go

if exists(select 1 from sys.extended_properties p where
      p.major_id = object_id('Dravljanstvo')
  and p.minor_id = (select c.column_id from sys.columns c where c.object_id = p.major_id and c.name = 'Dravljanstvo')
)
begin
   declare @CurrentUser sysname
select @CurrentUser = user_name()
execute sp_dropextendedproperty 'MS_Description', 
   'schema', @CurrentUser, 'table', 'Dravljanstvo', 'column', 'Dravljanstvo'

end


select @CurrentUser = user_name()
execute sp_addextendedproperty 'MS_Description', 
   'https://www.nationsonline.org/oneworld/country_code_list.htm',
   'schema', @CurrentUser, 'table', 'Dravljanstvo', 'column', 'Dravljanstvo'
go

/*==============================================================*/
/* Index: Dravljanstvo2_FK                                     */
/*==============================================================*/




create nonclustered index Dravljanstvo2_FK on Dravljanstvo (Dravljanstvo ASC)
go

/*==============================================================*/
/* Index: Dravljanstvo_FK                                      */
/*==============================================================*/




create nonclustered index Dravljanstvo_FK on Dravljanstvo ("Oznaka drzave" ASC,
  Identifikator ASC,
  Zaposleni ASC)
go

/*==============================================================*/
/* Table: "Dravno uredenje"                                    */
/*==============================================================*/
create table "Dravno uredenje" (
   Oznaka               char(1)              not null,
   Naziv                varchar(120)         not null,
   Opis                 varchar(256)         null,
   constraint "PK_DRAVNO UREĞENJE" primary key (Oznaka)
)
go

/*==============================================================*/
/* Table: "Evidencija dogadjaja"                                */
/*==============================================================*/
create table "Evidencija dogadjaja" (
   Identifikator        int                  identity,
   "Oznaka drzave"      char(3)              not null,
   "Identifikator poslovnog sistema" bigint               not null,
   "User ID"            varchar(30)          not null,
   "Identifikator tipa dogadjaja" int                  not null,
   "Datum i vrijeme"    datetime             not null,
   Tabela               varchar(200)         not null,
   "ID zapisa"          int                  not null,
   constraint "PK_EVIDENCIJA DOGADJAJA" primary key (Identifikator)
)
go

if exists(select 1 from sys.extended_properties p where
      p.major_id = object_id('"Evidencija dogadjaja"')
  and p.minor_id = (select c.column_id from sys.columns c where c.object_id = p.major_id and c.name = 'Oznaka drzave')
)
begin
   declare @CurrentUser sysname
select @CurrentUser = user_name()
execute sp_dropextendedproperty 'MS_Description', 
   'schema', @CurrentUser, 'table', 'Evidencija dogadjaja', 'column', 'Oznaka drzave'

end


select @CurrentUser = user_name()
execute sp_addextendedproperty 'MS_Description', 
   'https://www.nationsonline.org/oneworld/country_code_list.htm',
   'schema', @CurrentUser, 'table', 'Evidencija dogadjaja', 'column', 'Oznaka drzave'
go

/*==============================================================*/
/* Index: "Izvršena akcija_FK"                                  */
/*==============================================================*/




create nonclustered index "Izvršena akcija_FK" on "Evidencija dogadjaja" ("Oznaka drzave" ASC,
  "Identifikator poslovnog sistema" ASC,
  "User ID" ASC)
go

/*==============================================================*/
/* Index: "Tipizacija dogadaja_FK"                              */
/*==============================================================*/




create nonclustered index "Tipizacija dogadaja_FK" on "Evidencija dogadjaja" ("Identifikator tipa dogadjaja" ASC)
go

/*==============================================================*/
/* Table: "Evidencija gresaka"                                  */
/*==============================================================*/
create table "Evidencija gresaka" (
   Identifikator        int                  identity,
   "Oznaka drzave"      char(3)              null,
   "Identifikator poslovnog sistema" bigint               null,
   "User ID"            varchar(30)          null,
   Poruka               varchar(200)         not null,
   "Datum i vrijeme"    datetime             not null,
   "Stack trace"        varchar(200)         null,
   constraint "PK_EVIDENCIJA GRESAKA" primary key (Identifikator)
)
go

if exists(select 1 from sys.extended_properties p where
      p.major_id = object_id('"Evidencija gresaka"')
  and p.minor_id = (select c.column_id from sys.columns c where c.object_id = p.major_id and c.name = 'Oznaka drzave')
)
begin
   declare @CurrentUser sysname
select @CurrentUser = user_name()
execute sp_dropextendedproperty 'MS_Description', 
   'schema', @CurrentUser, 'table', 'Evidencija gresaka', 'column', 'Oznaka drzave'

end


select @CurrentUser = user_name()
execute sp_addextendedproperty 'MS_Description', 
   'https://www.nationsonline.org/oneworld/country_code_list.htm',
   'schema', @CurrentUser, 'table', 'Evidencija gresaka', 'column', 'Oznaka drzave'
go

/*==============================================================*/
/* Index: "Prijavljeni korisnik_FK"                             */
/*==============================================================*/




create nonclustered index "Prijavljeni korisnik_FK" on "Evidencija gresaka" ("Oznaka drzave" ASC,
  "Identifikator poslovnog sistema" ASC,
  "User ID" ASC)
go

/*==============================================================*/
/* Table: "Evidencija pristupa"                                 */
/*==============================================================*/
create table "Evidencija pristupa" (
   Identifikator        int                  identity,
   "Oznaka drzave"      char(3)              not null,
   "Identifikator poslovnog sistema" bigint               not null,
   "User ID"            varchar(30)          not null,
   "Datum i vrijeme prijave" datetime             not null,
   "IP adresa"          varchar(15)          not null,
   constraint "PK_EVIDENCIJA PRISTUPA" primary key (Identifikator)
)
go

if exists(select 1 from sys.extended_properties p where
      p.major_id = object_id('"Evidencija pristupa"')
  and p.minor_id = (select c.column_id from sys.columns c where c.object_id = p.major_id and c.name = 'Oznaka drzave')
)
begin
   declare @CurrentUser sysname
select @CurrentUser = user_name()
execute sp_dropextendedproperty 'MS_Description', 
   'schema', @CurrentUser, 'table', 'Evidencija pristupa', 'column', 'Oznaka drzave'

end


select @CurrentUser = user_name()
execute sp_addextendedproperty 'MS_Description', 
   'https://www.nationsonline.org/oneworld/country_code_list.htm',
   'schema', @CurrentUser, 'table', 'Evidencija pristupa', 'column', 'Oznaka drzave'
go

/*==============================================================*/
/* Index: "Korisnik pristupa sistemu_FK"                        */
/*==============================================================*/




create nonclustered index "Korisnik pristupa sistemu_FK" on "Evidencija pristupa" ("Oznaka drzave" ASC,
  "Identifikator poslovnog sistema" ASC,
  "User ID" ASC)
go

/*==============================================================*/
/* Table: "Glavni grad"                                         */
/*==============================================================*/
create table "Glavni grad" (
   "Redni broj"         numeric(1,0)         not null,
   "Oznaka drzave"      char(3)              not null,
   "Glavni grad"        int                  not null,
   Od                   datetime             not null,
   Do                   datetime             null,
   constraint "PK_GLAVNI GRAD" primary key ("Oznaka drzave", "Glavni grad", "Redni broj")
)
go

if exists(select 1 from sys.extended_properties p where
      p.major_id = object_id('"Glavni grad"')
  and p.minor_id = (select c.column_id from sys.columns c where c.object_id = p.major_id and c.name = 'Oznaka drzave')
)
begin
   declare @CurrentUser sysname
select @CurrentUser = user_name()
execute sp_dropextendedproperty 'MS_Description', 
   'schema', @CurrentUser, 'table', 'Glavni grad', 'column', 'Oznaka drzave'

end


select @CurrentUser = user_name()
execute sp_addextendedproperty 'MS_Description', 
   'https://www.nationsonline.org/oneworld/country_code_list.htm',
   'schema', @CurrentUser, 'table', 'Glavni grad', 'column', 'Oznaka drzave'
go

/*==============================================================*/
/* Index: "Glavni grad_FK"                                      */
/*==============================================================*/




create nonclustered index "Glavni grad_FK" on "Glavni grad" ("Oznaka drzave" ASC)
go

/*==============================================================*/
/* Index: "Glavni grad u dravi_FK"                             */
/*==============================================================*/




create nonclustered index "Glavni grad u dravi_FK" on "Glavni grad" ("Oznaka drzave" ASC,
  "Glavni grad" ASC)
go

/*==============================================================*/
/* Table: "Istorija uredenja"                                   */
/*==============================================================*/
create table "Istorija uredenja" (
   Drava               char(3)              not null,
   "Redni broj"         numeric(2,0)         not null,
   "Dravno uredenje"   char(1)              not null,
   Od                   datetime             not null,
   Do                   datetime             null,
   constraint "PK_ISTORIJA UREĞENJA" primary key (Drava, "Redni broj")
)
go

if exists(select 1 from sys.extended_properties p where
      p.major_id = object_id('"Istorija uredenja"')
  and p.minor_id = (select c.column_id from sys.columns c where c.object_id = p.major_id and c.name = 'Drava')
)
begin
   declare @CurrentUser sysname
select @CurrentUser = user_name()
execute sp_dropextendedproperty 'MS_Description', 
   'schema', @CurrentUser, 'table', 'Istorija uredenja', 'column', 'Drava'

end


select @CurrentUser = user_name()
execute sp_addextendedproperty 'MS_Description', 
   'https://www.nationsonline.org/oneworld/country_code_list.htm',
   'schema', @CurrentUser, 'table', 'Istorija uredenja', 'column', 'Drava'
go

/*==============================================================*/
/* Index: "Kroz istoriju_FK"                                    */
/*==============================================================*/




create nonclustered index "Kroz istoriju_FK" on "Istorija uredenja" (Drava ASC)
go

/*==============================================================*/
/* Index: "Uredenje drave_FK"                                  */
/*==============================================================*/




create nonclustered index "Uredenje drave_FK" on "Istorija uredenja" ("Dravno uredenje" ASC)
go

/*==============================================================*/
/* Table: "Izabrani tipovi organizacione jedinice"              */
/*==============================================================*/
create table "Izabrani tipovi organizacione jedinice" (
   "Tip organizacione jedinice" char(1)              not null,
   "Oznaka drzave"      char(3)              not null,
   "Poslovni sistem"    bigint               not null,
   Aktivan              bit                  not null,
   constraint "PK_IZABRANI TIPOVI ORGANIZACIO" primary key ("Tip organizacione jedinice", "Oznaka drzave", "Poslovni sistem")
)
go

if exists(select 1 from sys.extended_properties p where
      p.major_id = object_id('"Izabrani tipovi organizacione jedinice"')
  and p.minor_id = (select c.column_id from sys.columns c where c.object_id = p.major_id and c.name = 'Oznaka drzave')
)
begin
   declare @CurrentUser sysname
select @CurrentUser = user_name()
execute sp_dropextendedproperty 'MS_Description', 
   'schema', @CurrentUser, 'table', 'Izabrani tipovi organizacione jedinice', 'column', 'Oznaka drzave'

end


select @CurrentUser = user_name()
execute sp_addextendedproperty 'MS_Description', 
   'https://www.nationsonline.org/oneworld/country_code_list.htm',
   'schema', @CurrentUser, 'table', 'Izabrani tipovi organizacione jedinice', 'column', 'Oznaka drzave'
go

/*==============================================================*/
/* Index: "Izabrana tipizacija organizacione jedinice_FK"       */
/*==============================================================*/




create nonclustered index "Izabrana tipizacija organizacione jedinice_FK" on "Izabrani tipovi organizacione jedinice" ("Tip organizacione jedinice" ASC)
go

/*==============================================================*/
/* Index: "Izbor tipizacije po poslovnom sistemu_FK"            */
/*==============================================================*/




create nonclustered index "Izbor tipizacije po poslovnom sistemu_FK" on "Izabrani tipovi organizacione jedinice" ("Oznaka drzave" ASC,
  "Poslovni sistem" ASC)
go

/*==============================================================*/
/* Table: Izvještaj                                             */
/*==============================================================*/
create table Izvještaj (
   Identifikator        int                  identity,
   "Identifikator tipa izvjestaja" int                  not null,
   "Oznaka drzave"      char(3)              not null,
   "Poslovni sistem"    bigint               not null,
   "Rb evidencije kreatora izvjestaja" int                  not null,
   Naziv                varchar(30)          not null,
   Opis                 varchar(100)         null,
   "Datum kreiranja"    datetime             not null,
   constraint PK_IZVJEŠTAJ primary key (Identifikator)
)
go

if exists(select 1 from sys.extended_properties p where
      p.major_id = object_id('Izvještaj')
  and p.minor_id = (select c.column_id from sys.columns c where c.object_id = p.major_id and c.name = 'Oznaka drzave')
)
begin
   declare @CurrentUser sysname
select @CurrentUser = user_name()
execute sp_dropextendedproperty 'MS_Description', 
   'schema', @CurrentUser, 'table', 'Izvještaj', 'column', 'Oznaka drzave'

end


select @CurrentUser = user_name()
execute sp_addextendedproperty 'MS_Description', 
   'https://www.nationsonline.org/oneworld/country_code_list.htm',
   'schema', @CurrentUser, 'table', 'Izvještaj', 'column', 'Oznaka drzave'
go

/*==============================================================*/
/* Index: "Kreira izvještaj_FK"                                 */
/*==============================================================*/




create nonclustered index "Kreira izvještaj_FK" on Izvještaj ("Oznaka drzave" ASC,
  "Poslovni sistem" ASC,
  "Rb evidencije kreatora izvjestaja" ASC)
go

/*==============================================================*/
/* Index: "Tipizacija izvještaja_FK"                            */
/*==============================================================*/




create nonclustered index "Tipizacija izvještaja_FK" on Izvještaj ("Identifikator tipa izvjestaja" ASC)
go

/*==============================================================*/
/* Table: "Izvoz izvještaja"                                    */
/*==============================================================*/
create table "Izvoz izvještaja" (
   Identifikator        int                  identity,
   "Identifikator izvjestaja" int                  not null,
   Naziv                varchar(30)          not null,
   constraint "PK_IZVOZ IZVJEŠTAJA" primary key (Identifikator)
)
go

/*==============================================================*/
/* Index: "Eksportovanje izvještaja_FK"                         */
/*==============================================================*/




create nonclustered index "Eksportovanje izvještaja_FK" on "Izvoz izvještaja" ("Identifikator izvjestaja" ASC)
go

/*==============================================================*/
/* Table: "Katalog radnih mjesta"                               */
/*==============================================================*/
create table "Katalog radnih mjesta" (
   Oznaka               numeric(4,0)         identity,
   "Oznaka drzave"      char(3)              not null,
   "Poslovni sistem"    bigint               not null,
   "Naziv radnog mjesta" varchar(120)         not null,
   "Planski broj izvršilaca" numeric(3,0)         not null,
   constraint "PK_KATALOG RADNIH MJESTA" primary key ("Oznaka drzave", "Poslovni sistem", Oznaka)
)
go

if exists(select 1 from sys.extended_properties p where
      p.major_id = object_id('"Katalog radnih mjesta"')
  and p.minor_id = (select c.column_id from sys.columns c where c.object_id = p.major_id and c.name = 'Oznaka drzave')
)
begin
   declare @CurrentUser sysname
select @CurrentUser = user_name()
execute sp_dropextendedproperty 'MS_Description', 
   'schema', @CurrentUser, 'table', 'Katalog radnih mjesta', 'column', 'Oznaka drzave'

end


select @CurrentUser = user_name()
execute sp_addextendedproperty 'MS_Description', 
   'https://www.nationsonline.org/oneworld/country_code_list.htm',
   'schema', @CurrentUser, 'table', 'Katalog radnih mjesta', 'column', 'Oznaka drzave'
go

/*==============================================================*/
/* Index: "Ima radna mjesta_FK"                                 */
/*==============================================================*/




create nonclustered index "Ima radna mjesta_FK" on "Katalog radnih mjesta" ("Oznaka drzave" ASC,
  "Poslovni sistem" ASC)
go

/*==============================================================*/
/* Table: "Katalog zanimanja"                                   */
/*==============================================================*/
create table "Katalog zanimanja" (
   Drava               char(3)              not null,
   Zanimanje            int                  not null,
   Naziv                varchar(120)         not null,
   constraint "PK_KATALOG ZANIMANJA" primary key (Drava, Zanimanje)
)
go

if exists(select 1 from sys.extended_properties p where
      p.major_id = object_id('"Katalog zanimanja"')
  and p.minor_id = (select c.column_id from sys.columns c where c.object_id = p.major_id and c.name = 'Drava')
)
begin
   declare @CurrentUser sysname
select @CurrentUser = user_name()
execute sp_dropextendedproperty 'MS_Description', 
   'schema', @CurrentUser, 'table', 'Katalog zanimanja', 'column', 'Drava'

end


select @CurrentUser = user_name()
execute sp_addextendedproperty 'MS_Description', 
   'https://www.nationsonline.org/oneworld/country_code_list.htm',
   'schema', @CurrentUser, 'table', 'Katalog zanimanja', 'column', 'Drava'
go

/*==============================================================*/
/* Index: "Registrovana zanimanja_FK"                           */
/*==============================================================*/




create nonclustered index "Registrovana zanimanja_FK" on "Katalog zanimanja" (Drava ASC)
go

/*==============================================================*/
/* Table: "Katalog zvanja"                                      */
/*==============================================================*/
create table "Katalog zvanja" (
   Dr_Oznaka           char(3)              not null,
   Oznaka               char(2)              not null,
   Naziv                varchar(120)         not null,
   Opis                 varchar(256)         null,
   constraint "PK_KATALOG ZVANJA" primary key (Dr_Oznaka, Oznaka)
)
go

if exists(select 1 from sys.extended_properties p where
      p.major_id = object_id('"Katalog zvanja"')
  and p.minor_id = (select c.column_id from sys.columns c where c.object_id = p.major_id and c.name = 'Dr_Oznaka')
)
begin
   declare @CurrentUser sysname
select @CurrentUser = user_name()
execute sp_dropextendedproperty 'MS_Description', 
   'schema', @CurrentUser, 'table', 'Katalog zvanja', 'column', 'Dr_Oznaka'

end


select @CurrentUser = user_name()
execute sp_addextendedproperty 'MS_Description', 
   'https://www.nationsonline.org/oneworld/country_code_list.htm',
   'schema', @CurrentUser, 'table', 'Katalog zvanja', 'column', 'Dr_Oznaka'
go

/*==============================================================*/
/* Index: "Katalog zvanja_FK"                                   */
/*==============================================================*/




create nonclustered index "Katalog zvanja_FK" on "Katalog zvanja" (Dr_Oznaka ASC)
go

/*==============================================================*/
/* Table: "Korisnicki nalog"                                    */
/*==============================================================*/
create table "Korisnicki nalog" (
   "Oznaka drzave"      char(3)              not null,
   "Poslovni sistem"    bigint               not null,
   "User ID"            varchar(30)          not null,
   Zaposleni            int                  not null,
   Username             varchar(15)          not null,
   Password             varchar(256)         null,
   "Datum registracije" datetime             not null,
   Aktivan              bit                  not null,
   constraint "PK_KORISNICKI NALOG" primary key ("Oznaka drzave", "Poslovni sistem", "User ID")
)
go

if exists(select 1 from sys.extended_properties p where
      p.major_id = object_id('"Korisnicki nalog"')
  and p.minor_id = (select c.column_id from sys.columns c where c.object_id = p.major_id and c.name = 'Oznaka drzave')
)
begin
   declare @CurrentUser sysname
select @CurrentUser = user_name()
execute sp_dropextendedproperty 'MS_Description', 
   'schema', @CurrentUser, 'table', 'Korisnicki nalog', 'column', 'Oznaka drzave'

end


select @CurrentUser = user_name()
execute sp_addextendedproperty 'MS_Description', 
   'https://www.nationsonline.org/oneworld/country_code_list.htm',
   'schema', @CurrentUser, 'table', 'Korisnicki nalog', 'column', 'Oznaka drzave'
go

/*==============================================================*/
/* Index: "Nalog zaposlenog_FK"                                 */
/*==============================================================*/




create nonclustered index "Nalog zaposlenog_FK" on "Korisnicki nalog" ("Oznaka drzave" ASC,
  "Poslovni sistem" ASC,
  Zaposleni ASC)
go

/*==============================================================*/
/* Index: "Registrovani korisnici_FK"                           */
/*==============================================================*/




create nonclustered index "Registrovani korisnici_FK" on "Korisnicki nalog" ("Oznaka drzave" ASC,
  "Poslovni sistem" ASC)
go

/*==============================================================*/
/* Table: Lijek                                                 */
/*==============================================================*/
create table Lijek (
   Identifikator        int                  identity,
   "Identifikator tipa lijeka" int                  not null,
   "Identifikator oblika lijeka" int                  not null,
   Naziv                varchar(50)          not null,
   Opis                 varchar(150)         null,
   "Datum proizvodnje"  datetime             not null,
   "Datum isteka"       datetime             not null,
   Proizvodac           varchar(50)          not null,
   Doza                 varchar(20)          not null,
   Indikacije           varchar(150)         null,
   Recept               bit                  not null,
   "U upotrebi"         bit                  not null,
   "Cijena sa receptom" float                not null,
   "Cijena bez recepta" float                not null,
   constraint PK_LIJEK primary key (Identifikator)
)
go

/*==============================================================*/
/* Index: "Oblik lijeka_FK"                                     */
/*==============================================================*/




create nonclustered index "Oblik lijeka_FK" on Lijek ("Identifikator oblika lijeka" ASC)
go

/*==============================================================*/
/* Index: "Tipizacija lijeka_FK"                                */
/*==============================================================*/




create nonclustered index "Tipizacija lijeka_FK" on Lijek ("Identifikator tipa lijeka" ASC)
go

/*==============================================================*/
/* Table: "Lijek na receptu"                                    */
/*==============================================================*/
create table "Lijek na receptu" (
   Identifikator        int                  identity,
   "Identifikator recepta" int                  not null,
   "Identifikator lijeka" int                  not null,
   constraint "PK_LIJEK NA RECEPTU" primary key ("Identifikator recepta", "Identifikator lijeka", Identifikator)
)
go

/*==============================================================*/
/* Index: "Lijek ima recept_FK"                                 */
/*==============================================================*/




create nonclustered index "Lijek ima recept_FK" on "Lijek na receptu" ("Identifikator lijeka" ASC)
go

/*==============================================================*/
/* Index: "Recept za lijek_FK"                                  */
/*==============================================================*/




create nonclustered index "Recept za lijek_FK" on "Lijek na receptu" ("Identifikator recepta" ASC)
go

/*==============================================================*/
/* Table: "Lijek poslovnog saradnika"                           */
/*==============================================================*/
create table "Lijek poslovnog saradnika" (
   Identifikator        int                  not null,
   "Identifikator lijeka" int                  not null,
   "Poslovni saradnik"  int                  not null,
   Kolicina             int                  not null,
   Od                   datetime             not null,
   Do                   datetime             null,
   constraint "PK_LIJEK POSLOVNOG SARADNIKA" primary key ("Poslovni saradnik", "Identifikator lijeka", Identifikator)
)
go

/*==============================================================*/
/* Index: "Lijek pripada poslovnom saradniku_FK"                */
/*==============================================================*/




create nonclustered index "Lijek pripada poslovnom saradniku_FK" on "Lijek poslovnog saradnika" ("Identifikator lijeka" ASC)
go

/*==============================================================*/
/* Index: "Poslovni saradnik ima lijek_FK"                      */
/*==============================================================*/




create nonclustered index "Poslovni saradnik ima lijek_FK" on "Lijek poslovnog saradnika" ("Poslovni saradnik" ASC)
go

/*==============================================================*/
/* Table: "Lijek u centralnom skladištu"                        */
/*==============================================================*/
create table "Lijek u centralnom skladištu" (
   Identifikator        int                  identity,
   "Identifikator lijeka" int                  not null,
   "Identifikator poslovnog sistema" bigint               not null,
   "Identifikator organizacione jedinice" numeric(4)           not null,
   "Oznaka drzave"      char(3)              not null,
   Kolicina             int                  not null,
   Od                   datetime             not null,
   Do                   datetime             null,
   constraint "PK_LIJEK U CENTRALNOM SKLADIŠT" primary key ("Identifikator poslovnog sistema", "Identifikator organizacione jedinice", "Oznaka drzave", "Identifikator lijeka", Identifikator)
)
go

if exists(select 1 from sys.extended_properties p where
      p.major_id = object_id('"Lijek u centralnom skladištu"')
  and p.minor_id = (select c.column_id from sys.columns c where c.object_id = p.major_id and c.name = 'Oznaka drzave')
)
begin
   declare @CurrentUser sysname
select @CurrentUser = user_name()
execute sp_dropextendedproperty 'MS_Description', 
   'schema', @CurrentUser, 'table', 'Lijek u centralnom skladištu', 'column', 'Oznaka drzave'

end


select @CurrentUser = user_name()
execute sp_addextendedproperty 'MS_Description', 
   'https://www.nationsonline.org/oneworld/country_code_list.htm',
   'schema', @CurrentUser, 'table', 'Lijek u centralnom skladištu', 'column', 'Oznaka drzave'
go

/*==============================================================*/
/* Index: "Centralno skladište ima lijek_FK"                    */
/*==============================================================*/




create nonclustered index "Centralno skladište ima lijek_FK" on "Lijek u centralnom skladištu" ("Identifikator poslovnog sistema" ASC,
  "Identifikator organizacione jedinice" ASC,
  "Oznaka drzave" ASC)
go

/*==============================================================*/
/* Index: "Lijek pripada centralnom skladištu_FK"               */
/*==============================================================*/




create nonclustered index "Lijek pripada centralnom skladištu_FK" on "Lijek u centralnom skladištu" ("Identifikator lijeka" ASC)
go

/*==============================================================*/
/* Table: "Lijek u poslovnici"                                  */
/*==============================================================*/
create table "Lijek u poslovnici" (
   Identifikator        int                  identity,
   "Identifikator lijeka" int                  not null,
   "Identifikator poslovnog sistema" bigint               not null,
   "Identifikator organizacione jedinice" numeric(4)           not null,
   "Oznaka drzave"      char(3)              not null,
   Kolicina             int                  not null,
   Od                   datetime             not null,
   Do                   datetime             null,
   constraint "PK_LIJEK U POSLOVNICI" primary key ("Identifikator lijeka", "Identifikator poslovnog sistema", "Identifikator organizacione jedinice", "Oznaka drzave", Identifikator)
)
go

if exists(select 1 from sys.extended_properties p where
      p.major_id = object_id('"Lijek u poslovnici"')
  and p.minor_id = (select c.column_id from sys.columns c where c.object_id = p.major_id and c.name = 'Oznaka drzave')
)
begin
   declare @CurrentUser sysname
select @CurrentUser = user_name()
execute sp_dropextendedproperty 'MS_Description', 
   'schema', @CurrentUser, 'table', 'Lijek u poslovnici', 'column', 'Oznaka drzave'

end


select @CurrentUser = user_name()
execute sp_addextendedproperty 'MS_Description', 
   'https://www.nationsonline.org/oneworld/country_code_list.htm',
   'schema', @CurrentUser, 'table', 'Lijek u poslovnici', 'column', 'Oznaka drzave'
go

/*==============================================================*/
/* Index: "Lijek pripada poslovnici_FK"                         */
/*==============================================================*/




create nonclustered index "Lijek pripada poslovnici_FK" on "Lijek u poslovnici" ("Identifikator lijeka" ASC)
go

/*==============================================================*/
/* Index: "Poslovnica ima lijek_FK"                             */
/*==============================================================*/




create nonclustered index "Poslovnica ima lijek_FK" on "Lijek u poslovnici" ("Identifikator poslovnog sistema" ASC,
  "Identifikator organizacione jedinice" ASC,
  "Oznaka drzave" ASC)
go

/*==============================================================*/
/* Table: "Lista zvanja"                                        */
/*==============================================================*/
create table "Lista zvanja" (
   Dr_Oznaka           char(3)              not null,
   Zvanje               char(2)              not null,
   "Školska sprema"     char(2)              not null,
   Stepen               numeric(1)           not null,
   "Nivo obrazovanja"   smallint             not null,
   constraint "PK_LISTA ZVANJA" primary key (Stepen, "Nivo obrazovanja", "Školska sprema", Dr_Oznaka, Zvanje)
)
go

if exists(select 1 from sys.extended_properties p where
      p.major_id = object_id('"Lista zvanja"')
  and p.minor_id = (select c.column_id from sys.columns c where c.object_id = p.major_id and c.name = 'Dr_Oznaka')
)
begin
   declare @CurrentUser sysname
select @CurrentUser = user_name()
execute sp_dropextendedproperty 'MS_Description', 
   'schema', @CurrentUser, 'table', 'Lista zvanja', 'column', 'Dr_Oznaka'

end


select @CurrentUser = user_name()
execute sp_addextendedproperty 'MS_Description', 
   'https://www.nationsonline.org/oneworld/country_code_list.htm',
   'schema', @CurrentUser, 'table', 'Lista zvanja', 'column', 'Dr_Oznaka'
go

/*==============================================================*/
/* Index: "Lista zvanja_FK"                                     */
/*==============================================================*/




create nonclustered index "Lista zvanja_FK" on "Lista zvanja" (Dr_Oznaka ASC,
  Zvanje ASC)
go

/*==============================================================*/
/* Index: "Obuhvata zvanja_FK"                                  */
/*==============================================================*/




create nonclustered index "Obuhvata zvanja_FK" on "Lista zvanja" (Stepen ASC,
  "Nivo obrazovanja" ASC,
  "Školska sprema" ASC)
go

/*==============================================================*/
/* Table: Lokacija                                              */
/*==============================================================*/
create table Lokacija (
   Identifikator        int                  identity,
   Putanja              varchar(200)         not null,
   "Cloud lokacija"     bit                  not null,
   constraint PK_LOKACIJA primary key (Identifikator)
)
go

/*==============================================================*/
/* Table: "Metoda placanja"                                     */
/*==============================================================*/
create table "Metoda placanja" (
   Identifikator        int                  not null,
   Naziv                varchar(50)          not null,
   Opis                 varchar(150)         null,
   constraint "PK_METODA PLACANJA" primary key (Identifikator)
)
go

/*==============================================================*/
/* Table: "Mjesna zajednica"                                    */
/*==============================================================*/
create table "Mjesna zajednica" (
   Dr_Oznaka           char(3)              null,
   "Oznaka opštine"     numeric(3,0)         not null,
   Identifikator        numeric(2,0)         not null,
   "Naziv mjesne zajednice" varchar(120)         not null,
   "Mjesna kancelarija" int                  null,
   constraint "PK_MJESNA ZAJEDNICA" primary key ("Oznaka opštine", Identifikator)
)
go

if exists(select 1 from sys.extended_properties p where
      p.major_id = object_id('"Mjesna zajednica"')
  and p.minor_id = (select c.column_id from sys.columns c where c.object_id = p.major_id and c.name = 'Dr_Oznaka')
)
begin
   declare @CurrentUser sysname
select @CurrentUser = user_name()
execute sp_dropextendedproperty 'MS_Description', 
   'schema', @CurrentUser, 'table', 'Mjesna zajednica', 'column', 'Dr_Oznaka'

end


select @CurrentUser = user_name()
execute sp_addextendedproperty 'MS_Description', 
   'https://www.nationsonline.org/oneworld/country_code_list.htm',
   'schema', @CurrentUser, 'table', 'Mjesna zajednica', 'column', 'Dr_Oznaka'
go

/*==============================================================*/
/* Index: "Ima mjesne zajednice_FK"                             */
/*==============================================================*/




create nonclustered index "Ima mjesne zajednice_FK" on "Mjesna zajednica" (Dr_Oznaka ASC,
  "Oznaka opštine" ASC)
go

/*==============================================================*/
/* Index: "Mjesna kancelarija_FK"                               */
/*==============================================================*/




create nonclustered index "Mjesna kancelarija_FK" on "Mjesna zajednica" (Dr_Oznaka ASC,
  "Mjesna kancelarija" ASC)
go

/*==============================================================*/
/* Table: "Mjesno pokrivanje naselja"                           */
/*==============================================================*/
create table "Mjesno pokrivanje naselja" (
   "Oznaka drzave"      char(3)              not null,
   "Oznaka opštine"     numeric(3,0)         not null,
   "Naseljeno mjesto"   int                  not null,
   "Mjesna zajednica"   numeric(2,0)         not null,
   constraint "PK_MJESNO POKRIVANJE NASELJA" primary key ("Oznaka opštine", "Mjesna zajednica", "Naseljeno mjesto")
)
go

if exists(select 1 from sys.extended_properties p where
      p.major_id = object_id('"Mjesno pokrivanje naselja"')
  and p.minor_id = (select c.column_id from sys.columns c where c.object_id = p.major_id and c.name = 'Oznaka drzave')
)
begin
   declare @CurrentUser sysname
select @CurrentUser = user_name()
execute sp_dropextendedproperty 'MS_Description', 
   'schema', @CurrentUser, 'table', 'Mjesno pokrivanje naselja', 'column', 'Oznaka drzave'

end


select @CurrentUser = user_name()
execute sp_addextendedproperty 'MS_Description', 
   'https://www.nationsonline.org/oneworld/country_code_list.htm',
   'schema', @CurrentUser, 'table', 'Mjesno pokrivanje naselja', 'column', 'Oznaka drzave'
go

/*==============================================================*/
/* Index: "Mjesno pokrivanje naselja2_FK"                       */
/*==============================================================*/




create nonclustered index "Mjesno pokrivanje naselja2_FK" on "Mjesno pokrivanje naselja" ("Oznaka drzave" ASC,
  "Naseljeno mjesto" ASC)
go

/*==============================================================*/
/* Index: "Mjesno pokrivanje naselja_FK"                        */
/*==============================================================*/




create nonclustered index "Mjesno pokrivanje naselja_FK" on "Mjesno pokrivanje naselja" ("Oznaka opštine" ASC,
  "Mjesna zajednica" ASC)
go

/*==============================================================*/
/* Table: Nabavka                                               */
/*==============================================================*/
create table Nabavka (
   Identifikator        int                  identity,
   "Poslovni saradnik"  int                  not null,
   "Oznaka drzave"      char(3)              not null,
   "Poslovni sistem"    bigint               not null,
   "Rb evidencije odgovornog lica" int                  not null,
   "Identifikator ugovora" int                  not null,
   "Rb evidencije narucioca" int                  not null,
   "Rb evidencije preuzimaoca" int                  null,
   "Status nabavke"     int                  null,
   "Datum narudbe"     datetime             not null,
   "Datum isporuke"     datetime             null,
   Kolicina             int                  not null,
   Naziv                varchar(50)          not null,
   Opis                 varchar(150)         null,
   Vrijednost           float                not null,
   constraint PK_NABAVKA primary key ("Poslovni saradnik", "Oznaka drzave", "Poslovni sistem", "Rb evidencije odgovornog lica", "Identifikator ugovora", Identifikator)
)
go

if exists(select 1 from sys.extended_properties p where
      p.major_id = object_id('Nabavka')
  and p.minor_id = (select c.column_id from sys.columns c where c.object_id = p.major_id and c.name = 'Oznaka drzave')
)
begin
   declare @CurrentUser sysname
select @CurrentUser = user_name()
execute sp_dropextendedproperty 'MS_Description', 
   'schema', @CurrentUser, 'table', 'Nabavka', 'column', 'Oznaka drzave'

end


select @CurrentUser = user_name()
execute sp_addextendedproperty 'MS_Description', 
   'https://www.nationsonline.org/oneworld/country_code_list.htm',
   'schema', @CurrentUser, 'table', 'Nabavka', 'column', 'Oznaka drzave'
go

/*==============================================================*/
/* Index: "Narudba u ugovoru_FK"                               */
/*==============================================================*/




create nonclustered index "Narudba u ugovoru_FK" on Nabavka ("Poslovni saradnik" ASC,
  "Oznaka drzave" ASC,
  "Poslovni sistem" ASC,
  "Rb evidencije odgovornog lica" ASC,
  "Identifikator ugovora" ASC)
go

/*==============================================================*/
/* Index: Narucilac_FK                                          */
/*==============================================================*/




create nonclustered index Narucilac_FK on Nabavka ("Oznaka drzave" ASC,
  "Poslovni sistem" ASC,
  "Rb evidencije narucioca" ASC)
go

/*==============================================================*/
/* Index: Preuzimalac_FK                                        */
/*==============================================================*/




create nonclustered index Preuzimalac_FK on Nabavka ("Oznaka drzave" ASC,
  "Poslovni sistem" ASC,
  "Rb evidencije preuzimaoca" ASC)
go

/*==============================================================*/
/* Index: "ima status_FK"                                       */
/*==============================================================*/




create nonclustered index "ima status_FK" on Nabavka ("Status nabavke" ASC)
go

/*==============================================================*/
/* Table: "Nabavka lijeka"                                      */
/*==============================================================*/
create table "Nabavka lijeka" (
   Identifikator        int                  identity,
   "Identifikator statusa nabavke" int                  not null,
   "Oznaka drzave"      char(3)              not null,
   "Rb evidencije odgovornog lica" int                  not null,
   "Identifikator poslovnog sistema" bigint               not null,
   "Identifikator organizacione jedinice" numeric(4)           not null,
   "Datum nabavke"      datetime             not null,
   "Datum isporuke"     int                  null,
   "Ukupan iznos nabavke" float                not null,
   constraint "PK_NABAVKA LIJEKA" primary key (Identifikator)
)
go

if exists(select 1 from sys.extended_properties p where
      p.major_id = object_id('"Nabavka lijeka"')
  and p.minor_id = (select c.column_id from sys.columns c where c.object_id = p.major_id and c.name = 'Oznaka drzave')
)
begin
   declare @CurrentUser sysname
select @CurrentUser = user_name()
execute sp_dropextendedproperty 'MS_Description', 
   'schema', @CurrentUser, 'table', 'Nabavka lijeka', 'column', 'Oznaka drzave'

end


select @CurrentUser = user_name()
execute sp_addextendedproperty 'MS_Description', 
   'https://www.nationsonline.org/oneworld/country_code_list.htm',
   'schema', @CurrentUser, 'table', 'Nabavka lijeka', 'column', 'Oznaka drzave'
go

/*==============================================================*/
/* Index: "Nabavka za organizacionu jedinicu_FK"                */
/*==============================================================*/




create nonclustered index "Nabavka za organizacionu jedinicu_FK" on "Nabavka lijeka" ("Identifikator poslovnog sistema" ASC,
  "Identifikator organizacione jedinice" ASC,
  "Oznaka drzave" ASC)
go

/*==============================================================*/
/* Index: "Status nabavljenog lijeka_FK"                        */
/*==============================================================*/




create nonclustered index "Status nabavljenog lijeka_FK" on "Nabavka lijeka" ("Identifikator statusa nabavke" ASC)
go

/*==============================================================*/
/* Index: "Zaposleni izvrsio nabavku_FK"                        */
/*==============================================================*/




create nonclustered index "Zaposleni izvrsio nabavku_FK" on "Nabavka lijeka" ("Oznaka drzave" ASC,
  "Identifikator poslovnog sistema" ASC,
  "Rb evidencije odgovornog lica" ASC)
go

/*==============================================================*/
/* Table: Nadleznost                                            */
/*==============================================================*/
create table Nadleznost (
   Identifikator        int                  identity,
   "Identifikator sistematizacije" int                  not null,
   "Oznaka nadredjenog" numeric(4,0)         not null,
   "Oznaka podredjenog" numeric(4,0)         not null,
   "Oznaka drzave"      char(3)              not null,
   "Identifikator poslovnog sistema" bigint               not null,
   constraint PK_NADLEZNOST primary key ("Identifikator sistematizacije", "Oznaka nadredjenog", "Oznaka drzave", "Identifikator poslovnog sistema", "Oznaka podredjenog", Identifikator)
)
go

if exists(select 1 from sys.extended_properties p where
      p.major_id = object_id('Nadleznost')
  and p.minor_id = (select c.column_id from sys.columns c where c.object_id = p.major_id and c.name = 'Oznaka drzave')
)
begin
   declare @CurrentUser sysname
select @CurrentUser = user_name()
execute sp_dropextendedproperty 'MS_Description', 
   'schema', @CurrentUser, 'table', 'Nadleznost', 'column', 'Oznaka drzave'

end


select @CurrentUser = user_name()
execute sp_addextendedproperty 'MS_Description', 
   'https://www.nationsonline.org/oneworld/country_code_list.htm',
   'schema', @CurrentUser, 'table', 'Nadleznost', 'column', 'Oznaka drzave'
go

/*==============================================================*/
/* Index: "Nadleznosti u sistematizaciji_FK"                    */
/*==============================================================*/




create nonclustered index "Nadleznosti u sistematizaciji_FK" on Nadleznost ("Identifikator sistematizacije" ASC)
go

/*==============================================================*/
/* Index: "je nadredjen_FK"                                     */
/*==============================================================*/




create nonclustered index "je nadredjen_FK" on Nadleznost ("Oznaka drzave" ASC,
  "Identifikator poslovnog sistema" ASC,
  "Oznaka nadredjenog" ASC)
go

/*==============================================================*/
/* Index: "je podredjen_FK"                                     */
/*==============================================================*/




create nonclustered index "je podredjen_FK" on Nadleznost ("Oznaka drzave" ASC,
  "Identifikator poslovnog sistema" ASC,
  "Oznaka podredjenog" ASC)
go

/*==============================================================*/
/* Table: "Naseljeno mjesto"                                    */
/*==============================================================*/
create table "Naseljeno mjesto" (
   Oznaka               int                  not null,
   "Oznaka drzave"      char(3)              not null,
   "Naziv mjesta"       varchar(120)         not null,
   "PTT oznaka"         varchar(12)          null,
   constraint "PK_NASELJENO MJESTO" primary key ("Oznaka drzave", Oznaka)
)
go

if exists(select 1 from sys.extended_properties p where
      p.major_id = object_id('"Naseljeno mjesto"')
  and p.minor_id = (select c.column_id from sys.columns c where c.object_id = p.major_id and c.name = 'Oznaka drzave')
)
begin
   declare @CurrentUser sysname
select @CurrentUser = user_name()
execute sp_dropextendedproperty 'MS_Description', 
   'schema', @CurrentUser, 'table', 'Naseljeno mjesto', 'column', 'Oznaka drzave'

end


select @CurrentUser = user_name()
execute sp_addextendedproperty 'MS_Description', 
   'https://www.nationsonline.org/oneworld/country_code_list.htm',
   'schema', @CurrentUser, 'table', 'Naseljeno mjesto', 'column', 'Oznaka drzave'
go

/*==============================================================*/
/* Index: "Sadri naselja_FK"                                   */
/*==============================================================*/




create nonclustered index "Sadri naselja_FK" on "Naseljeno mjesto" ("Oznaka drzave" ASC)
go

/*==============================================================*/
/* Table: "Nivo obrazovanja"                                    */
/*==============================================================*/
create table "Nivo obrazovanja" (
   Stepen               numeric(1)           not null,
   "Nivo obrazovanja"   smallint             not null,
   "Naziv nivoa"        varchar(120)         not null,
   constraint "PK_NIVO OBRAZOVANJA" primary key (Stepen, "Nivo obrazovanja")
)
go

/*==============================================================*/
/* Table: "Oblik lijeka"                                        */
/*==============================================================*/
create table "Oblik lijeka" (
   Identifikator        int                  not null,
   Naziv                varchar(50)          not null,
   Opis                 varchar(150)         null,
   constraint "PK_OBLIK LIJEKA" primary key (Identifikator)
)
go

/*==============================================================*/
/* Table: "Obrazuju za"                                         */
/*==============================================================*/
create table "Obrazuju za" (
   "Oznaka drzave"      char(3)              not null,
   "Poslovni sistem"    bigint               not null,
   "Školska sprema"     char(2)              not null,
   Stepen               numeric(1)           not null,
   "Nivo obrazovanja"   smallint             not null,
   constraint "PK_OBRAZUJU ZA" primary key (Stepen, "Nivo obrazovanja", "Školska sprema", "Oznaka drzave", "Poslovni sistem")
)
go

if exists(select 1 from sys.extended_properties p where
      p.major_id = object_id('"Obrazuju za"')
  and p.minor_id = (select c.column_id from sys.columns c where c.object_id = p.major_id and c.name = 'Oznaka drzave')
)
begin
   declare @CurrentUser sysname
select @CurrentUser = user_name()
execute sp_dropextendedproperty 'MS_Description', 
   'schema', @CurrentUser, 'table', 'Obrazuju za', 'column', 'Oznaka drzave'

end


select @CurrentUser = user_name()
execute sp_addextendedproperty 'MS_Description', 
   'https://www.nationsonline.org/oneworld/country_code_list.htm',
   'schema', @CurrentUser, 'table', 'Obrazuju za', 'column', 'Oznaka drzave'
go

/*==============================================================*/
/* Index: "Obrazuju za2_FK"                                     */
/*==============================================================*/




create nonclustered index "Obrazuju za2_FK" on "Obrazuju za" ("Oznaka drzave" ASC,
  "Poslovni sistem" ASC)
go

/*==============================================================*/
/* Index: "Školske spreme_FK"                                   */
/*==============================================================*/




create nonclustered index "Školske spreme_FK" on "Obrazuju za" (Stepen ASC,
  "Nivo obrazovanja" ASC,
  "Školska sprema" ASC)
go

/*==============================================================*/
/* Table: "Obuhvata naselja"                                    */
/*==============================================================*/
create table "Obuhvata naselja" (
   Oznaka               char(1)              not null,
   "Oznaka regiona"     smallint             not null,
   "Oznaka drzave"      char(3)              not null,
   "Naseljeno mjesto"   int                  not null,
   constraint "PK_OBUHVATA NASELJA" primary key ("Oznaka drzave", "Naseljeno mjesto", Oznaka, "Oznaka regiona")
)
go

if exists(select 1 from sys.extended_properties p where
      p.major_id = object_id('"Obuhvata naselja"')
  and p.minor_id = (select c.column_id from sys.columns c where c.object_id = p.major_id and c.name = 'Oznaka drzave')
)
begin
   declare @CurrentUser sysname
select @CurrentUser = user_name()
execute sp_dropextendedproperty 'MS_Description', 
   'schema', @CurrentUser, 'table', 'Obuhvata naselja', 'column', 'Oznaka drzave'

end


select @CurrentUser = user_name()
execute sp_addextendedproperty 'MS_Description', 
   'https://www.nationsonline.org/oneworld/country_code_list.htm',
   'schema', @CurrentUser, 'table', 'Obuhvata naselja', 'column', 'Oznaka drzave'
go

/*==============================================================*/
/* Index: "Obuhvata naselja2_FK"                                */
/*==============================================================*/




create nonclustered index "Obuhvata naselja2_FK" on "Obuhvata naselja" (Oznaka ASC,
  "Oznaka regiona" ASC)
go

/*==============================================================*/
/* Index: "Obuhvata naselja_FK"                                 */
/*==============================================================*/




create nonclustered index "Obuhvata naselja_FK" on "Obuhvata naselja" ("Oznaka drzave" ASC,
  "Naseljeno mjesto" ASC)
go

/*==============================================================*/
/* Table: "Obuhvata opštine"                                    */
/*==============================================================*/
create table "Obuhvata opštine" (
   "Oznaka drzave"      char(3)              not null,
   "Oznaka opštine"     numeric(3,0)         not null,
   "Naseljeno mjesto"   int                  not null,
   constraint "PK_OBUHVATA OPŠTINE" primary key ("Oznaka opštine", "Oznaka drzave", "Naseljeno mjesto")
)
go

if exists(select 1 from sys.extended_properties p where
      p.major_id = object_id('"Obuhvata opštine"')
  and p.minor_id = (select c.column_id from sys.columns c where c.object_id = p.major_id and c.name = 'Oznaka drzave')
)
begin
   declare @CurrentUser sysname
select @CurrentUser = user_name()
execute sp_dropextendedproperty 'MS_Description', 
   'schema', @CurrentUser, 'table', 'Obuhvata opštine', 'column', 'Oznaka drzave'

end


select @CurrentUser = user_name()
execute sp_addextendedproperty 'MS_Description', 
   'https://www.nationsonline.org/oneworld/country_code_list.htm',
   'schema', @CurrentUser, 'table', 'Obuhvata opštine', 'column', 'Oznaka drzave'
go

/*==============================================================*/
/* Index: "Obuhvata opštine2_FK"                                */
/*==============================================================*/




create nonclustered index "Obuhvata opštine2_FK" on "Obuhvata opštine" ("Oznaka drzave" ASC,
  "Naseljeno mjesto" ASC)
go

/*==============================================================*/
/* Index: "Obuhvata opštine_FK"                                 */
/*==============================================================*/




create nonclustered index "Obuhvata opštine_FK" on "Obuhvata opštine" ("Oznaka drzave" ASC,
  "Oznaka opštine" ASC)
go

/*==============================================================*/
/* Table: Opština                                               */
/*==============================================================*/
create table Opština (
   "Oznaka opštine"     numeric(3,0)         not null,
   "Oznaka drzave"      char(3)              not null,
   "Naziv opštine"      varchar(120)         not null,
   "Sjedište opštine"   int                  null,
   constraint PK_OPŠTINA primary key ("Oznaka drzave", "Oznaka opštine")
)
go

if exists(select 1 from sys.extended_properties p where
      p.major_id = object_id('Opština')
  and p.minor_id = (select c.column_id from sys.columns c where c.object_id = p.major_id and c.name = 'Oznaka drzave')
)
begin
   declare @CurrentUser sysname
select @CurrentUser = user_name()
execute sp_dropextendedproperty 'MS_Description', 
   'schema', @CurrentUser, 'table', 'Opština', 'column', 'Oznaka drzave'

end


select @CurrentUser = user_name()
execute sp_addextendedproperty 'MS_Description', 
   'https://www.nationsonline.org/oneworld/country_code_list.htm',
   'schema', @CurrentUser, 'table', 'Opština', 'column', 'Oznaka drzave'
go

/*==============================================================*/
/* Index: "Lokalna samouprava_FK"                               */
/*==============================================================*/




create nonclustered index "Lokalna samouprava_FK" on Opština ("Oznaka drzave" ASC)
go

/*==============================================================*/
/* Index: "Središte opštine_FK"                                 */
/*==============================================================*/




create nonclustered index "Središte opštine_FK" on Opština ("Oznaka drzave" ASC,
  "Sjedište opštine" ASC)
go

/*==============================================================*/
/* Table: "Organizacija potrosnih resursa"                      */
/*==============================================================*/
create table "Organizacija potrosnih resursa" (
   Identifikator        int                  identity,
   "Identifikator potrosnog resursa" char(5)              not null,
   "Identifikator poslovnog sistema" bigint               not null,
   "Oznaka organizacione jedinice" numeric(4)           not null,
   "Oznaka drzave"      char(3)              not null,
   Od                   datetime             not null,
   Do                   datetime             null,
   constraint "PK_ORGANIZACIJA POTROSNIH RESU" primary key ("Identifikator poslovnog sistema", "Oznaka organizacione jedinice", "Oznaka drzave", "Identifikator potrosnog resursa", Identifikator)
)
go

if exists(select 1 from sys.extended_properties p where
      p.major_id = object_id('"Organizacija potrosnih resursa"')
  and p.minor_id = (select c.column_id from sys.columns c where c.object_id = p.major_id and c.name = 'Oznaka drzave')
)
begin
   declare @CurrentUser sysname
select @CurrentUser = user_name()
execute sp_dropextendedproperty 'MS_Description', 
   'schema', @CurrentUser, 'table', 'Organizacija potrosnih resursa', 'column', 'Oznaka drzave'

end


select @CurrentUser = user_name()
execute sp_addextendedproperty 'MS_Description', 
   'https://www.nationsonline.org/oneworld/country_code_list.htm',
   'schema', @CurrentUser, 'table', 'Organizacija potrosnih resursa', 'column', 'Oznaka drzave'
go

/*==============================================================*/
/* Index: "Organizaciona jedinica sadri_FK"                    */
/*==============================================================*/




create nonclustered index "Organizaciona jedinica sadri_FK" on "Organizacija potrosnih resursa" ("Identifikator poslovnog sistema" ASC,
  "Oznaka organizacione jedinice" ASC,
  "Oznaka drzave" ASC)
go

/*==============================================================*/
/* Index: "Resurs pripada_FK"                                   */
/*==============================================================*/




create nonclustered index "Resurs pripada_FK" on "Organizacija potrosnih resursa" ("Identifikator potrosnog resursa" ASC)
go

/*==============================================================*/
/* Table: "Organizacija trajnih resursa"                        */
/*==============================================================*/
create table "Organizacija trajnih resursa" (
   Identifikator        int                  identity,
   "Identifikator poslovnog sistema" bigint               not null,
   "Oznaka organizacione jedinice" numeric(4)           not null,
   "Oznaka drzave"      char(3)              not null,
   "Identifikator trajnog resursa" char(5)              not null,
   Od                   datetime             not null,
   Do                   datetime             null,
   constraint "PK_ORGANIZACIJA TRAJNIH RESURS" primary key ("Identifikator poslovnog sistema", "Oznaka organizacione jedinice", "Oznaka drzave", "Identifikator trajnog resursa", Identifikator)
)
go

if exists(select 1 from sys.extended_properties p where
      p.major_id = object_id('"Organizacija trajnih resursa"')
  and p.minor_id = (select c.column_id from sys.columns c where c.object_id = p.major_id and c.name = 'Oznaka drzave')
)
begin
   declare @CurrentUser sysname
select @CurrentUser = user_name()
execute sp_dropextendedproperty 'MS_Description', 
   'schema', @CurrentUser, 'table', 'Organizacija trajnih resursa', 'column', 'Oznaka drzave'

end


select @CurrentUser = user_name()
execute sp_addextendedproperty 'MS_Description', 
   'https://www.nationsonline.org/oneworld/country_code_list.htm',
   'schema', @CurrentUser, 'table', 'Organizacija trajnih resursa', 'column', 'Oznaka drzave'
go

/*==============================================================*/
/* Index: "Organizaciona jedinica posjeduje_FK"                 */
/*==============================================================*/




create nonclustered index "Organizaciona jedinica posjeduje_FK" on "Organizacija trajnih resursa" ("Identifikator poslovnog sistema" ASC,
  "Oznaka organizacione jedinice" ASC,
  "Oznaka drzave" ASC)
go

/*==============================================================*/
/* Index: "Resurs pridruen_FK"                                 */
/*==============================================================*/




create nonclustered index "Resurs pridruen_FK" on "Organizacija trajnih resursa" ("Identifikator trajnog resursa" ASC)
go

/*==============================================================*/
/* Table: "Organizaciona jedinica"                              */
/*==============================================================*/
create table "Organizaciona jedinica" (
   Oznaka               numeric(4)           identity,
   "Oznaka drzave"      char(3)              not null,
   "Identifikator poslovnog sistema" bigint               not null,
   "Tip organizacione jedinice" char(1)              not null,
   "Sjedište organizacione jedinice" int                  not null,
   Naziv                varchar(120)         not null,
   Adresa               varchar(120)         null,
   Telefon              varchar(11)          null,
   email                varchar(60)          null,
   constraint "PK_ORGANIZACIONA JEDINICA" primary key ("Identifikator poslovnog sistema", Oznaka, "Oznaka drzave")
)
go

if exists(select 1 from sys.extended_properties p where
      p.major_id = object_id('"Organizaciona jedinica"')
  and p.minor_id = (select c.column_id from sys.columns c where c.object_id = p.major_id and c.name = 'Oznaka drzave')
)
begin
   declare @CurrentUser sysname
select @CurrentUser = user_name()
execute sp_dropextendedproperty 'MS_Description', 
   'schema', @CurrentUser, 'table', 'Organizaciona jedinica', 'column', 'Oznaka drzave'

end


select @CurrentUser = user_name()
execute sp_addextendedproperty 'MS_Description', 
   'https://www.nationsonline.org/oneworld/country_code_list.htm',
   'schema', @CurrentUser, 'table', 'Organizaciona jedinica', 'column', 'Oznaka drzave'
go

/*==============================================================*/
/* Index: "Sjedište organizacione jedinice_FK"                  */
/*==============================================================*/




create nonclustered index "Sjedište organizacione jedinice_FK" on "Organizaciona jedinica" ("Oznaka drzave" ASC,
  "Sjedište organizacione jedinice" ASC)
go

/*==============================================================*/
/* Index: "Tipizacija organizacione jedinice_FK"                */
/*==============================================================*/




create nonclustered index "Tipizacija organizacione jedinice_FK" on "Organizaciona jedinica" ("Tip organizacione jedinice" ASC,
  "Oznaka drzave" ASC,
  "Identifikator poslovnog sistema" ASC)
go

/*==============================================================*/
/* Index: "Unutrašnja organizacija_FK"                          */
/*==============================================================*/




create nonclustered index "Unutrašnja organizacija_FK" on "Organizaciona jedinica" ("Oznaka drzave" ASC,
  "Identifikator poslovnog sistema" ASC)
go

/*==============================================================*/
/* Table: "Personalna restrikcija"                              */
/*==============================================================*/
create table "Personalna restrikcija" (
   Atr_Dr_Oznaka       char(3)              not null,
   Atr_Pos_Identifikator bigint               not null,
   Tab_Dr_Oznaka       char(3)              not null,
   Tab_Pos_Identifikator bigint               not null,
   "Oznaka drzave"      char(3)              not null,
   "Poslovni sistem"    bigint               not null,
   Tabela               bigint               not null,
   Atribut              bigint               not null,
   Korisnik             varchar(30)          not null,
   Rola                 char(2)              not null,
   Identifikator        bigint               not null,
   Dodavanje            bit                  not null,
   Brisanje             bit                  not null,
   Izmjena              bit                  not null,
   Pretraga             bit                  not null,
   constraint "PK_PERSONALNA RESTRIKCIJA" primary key (Atr_Dr_Oznaka, Atr_Pos_Identifikator, Atribut, Tab_Dr_Oznaka, Tab_Pos_Identifikator, Tabela, "Oznaka drzave", "Poslovni sistem", Korisnik, Rola, Identifikator)
)
go

if exists(select 1 from sys.extended_properties p where
      p.major_id = object_id('"Personalna restrikcija"')
  and p.minor_id = (select c.column_id from sys.columns c where c.object_id = p.major_id and c.name = 'Oznaka drzave')
)
begin
   declare @CurrentUser sysname
select @CurrentUser = user_name()
execute sp_dropextendedproperty 'MS_Description', 
   'schema', @CurrentUser, 'table', 'Personalna restrikcija', 'column', 'Oznaka drzave'

end


select @CurrentUser = user_name()
execute sp_addextendedproperty 'MS_Description', 
   'https://www.nationsonline.org/oneworld/country_code_list.htm',
   'schema', @CurrentUser, 'table', 'Personalna restrikcija', 'column', 'Oznaka drzave'
go

/*==============================================================*/
/* Index: "Personalna restrikcija2_FK"                          */
/*==============================================================*/




create nonclustered index "Personalna restrikcija2_FK" on "Personalna restrikcija" ("Oznaka drzave" ASC,
  "Poslovni sistem" ASC,
  Korisnik ASC,
  Rola ASC,
  Identifikator ASC)
go

/*==============================================================*/
/* Index: "Personalna restrikcija atributa_FK"                  */
/*==============================================================*/




create nonclustered index "Personalna restrikcija atributa_FK" on "Personalna restrikcija" ("Oznaka drzave" ASC,
  "Poslovni sistem" ASC,
  Atribut ASC)
go

/*==============================================================*/
/* Index: "Personalna restrikcija tabela_FK"                    */
/*==============================================================*/




create nonclustered index "Personalna restrikcija tabela_FK" on "Personalna restrikcija" ("Oznaka drzave" ASC,
  "Poslovni sistem" ASC,
  Tabela ASC)
go

/*==============================================================*/
/* Table: "Podaci o obrazovanju"                                */
/*==============================================================*/
create table "Podaci o obrazovanju" (
   Kat_Dr_Oznaka       char(3)              not null,
   "Poslovni sistem"    bigint               not null,
   Zaposleni            int                  not null,
   "Redni broj"         numeric(2,0)         not null,
   "Školska sprema"     char(2)              not null,
   Stepen               numeric(1)           not null,
   "Nivo obrazovanja"   smallint             not null,
   Zvanje               char(2)              not null,
   "Oznaka drzave"      char(3)              null,
   "Obrazovna ustanova" bigint               null,
   "Datum upisa"        datetime             not null,
   "Datum završetka"    datetime             not null,
   "Datum diplomiranja" datetime             null,
   "Broj diplome"       varchar(14)          null,
   constraint "PK_PODACI O OBRAZOVANJU" primary key (Kat_Dr_Oznaka, "Poslovni sistem", Zaposleni, "Redni broj")
)
go

if exists(select 1 from sys.extended_properties p where
      p.major_id = object_id('"Podaci o obrazovanju"')
  and p.minor_id = (select c.column_id from sys.columns c where c.object_id = p.major_id and c.name = 'Kat_Dr_Oznaka')
)
begin
   declare @CurrentUser sysname
select @CurrentUser = user_name()
execute sp_dropextendedproperty 'MS_Description', 
   'schema', @CurrentUser, 'table', 'Podaci o obrazovanju', 'column', 'Kat_Dr_Oznaka'

end


select @CurrentUser = user_name()
execute sp_addextendedproperty 'MS_Description', 
   'https://www.nationsonline.org/oneworld/country_code_list.htm',
   'schema', @CurrentUser, 'table', 'Podaci o obrazovanju', 'column', 'Kat_Dr_Oznaka'
go

if exists(select 1 from sys.extended_properties p where
      p.major_id = object_id('"Podaci o obrazovanju"')
  and p.minor_id = (select c.column_id from sys.columns c where c.object_id = p.major_id and c.name = 'Oznaka drzave')
)
begin
   declare @CurrentUser sysname
select @CurrentUser = user_name()
execute sp_dropextendedproperty 'MS_Description', 
   'schema', @CurrentUser, 'table', 'Podaci o obrazovanju', 'column', 'Oznaka drzave'

end


select @CurrentUser = user_name()
execute sp_addextendedproperty 'MS_Description', 
   'https://www.nationsonline.org/oneworld/country_code_list.htm',
   'schema', @CurrentUser, 'table', 'Podaci o obrazovanju', 'column', 'Oznaka drzave'
go

/*==============================================================*/
/* Index: "Obrazovna ustanova_FK"                               */
/*==============================================================*/




create nonclustered index "Obrazovna ustanova_FK" on "Podaci o obrazovanju" ("Oznaka drzave" ASC,
  "Obrazovna ustanova" ASC)
go

/*==============================================================*/
/* Index: "Podaci o obrazovanju_FK"                             */
/*==============================================================*/




create nonclustered index "Podaci o obrazovanju_FK" on "Podaci o obrazovanju" (Kat_Dr_Oznaka ASC,
  "Poslovni sistem" ASC,
  Zaposleni ASC)
go

/*==============================================================*/
/* Index: "Tipizacija zvanja_FK"                                */
/*==============================================================*/




create nonclustered index "Tipizacija zvanja_FK" on "Podaci o obrazovanju" (Kat_Dr_Oznaka ASC,
  Zvanje ASC)
go

/*==============================================================*/
/* Index: "Tipizacija školske sprema_FK"                        */
/*==============================================================*/




create nonclustered index "Tipizacija školske sprema_FK" on "Podaci o obrazovanju" (Stepen ASC,
  "Nivo obrazovanja" ASC,
  "Školska sprema" ASC)
go

/*==============================================================*/
/* Table: "Poslovni saradnik"                                   */
/*==============================================================*/
create table "Poslovni saradnik" (
   Identifikator        int                  identity,
   "Identifikator tipa saradnika" int                  not null,
   Naziv                varchar(100)         not null,
   Adresa               varchar(150)         null,
   Telefon              varchar(20)          null,
   Email                varchar(50)          null,
   www                  varchar(100)         null,
   PIB                  char(11)             not null,
   constraint "PK_POSLOVNI SARADNIK" primary key (Identifikator)
)
go

/*==============================================================*/
/* Index: "Tipizacija poslovnog saradnika_FK"                   */
/*==============================================================*/




create nonclustered index "Tipizacija poslovnog saradnika_FK" on "Poslovni saradnik" ("Identifikator tipa saradnika" ASC)
go

/*==============================================================*/
/* Table: "Poslovni sistem"                                     */
/*==============================================================*/
create table "Poslovni sistem" (
   Identifikator        bigint               identity,
   "Oznaka drzave"      char(3)              not null,
   "Tip poslovnog sistema" char(1)              not null,
   "Sjedište poslovnog sistema" int                  not null,
   Naziv                varchar(120)         not null,
   Adresa               varchar(120)         null,
   Telefon              varchar(11)          null,
   email                varchar(60)          null,
   www                  varchar(120)         null,
   "Registracioni broj" char(10)             not null,
   PIB                  char(11)             not null,
   "Datum registracije" datetime             not null,
   "Datum zatvaranja"   datetime             null,
   Memorandum           image                null,
   Logo                 image                null,
   Pecat                image                null,
   "Digitalni potpis"   image                null,
   "Oznaka drzave pravnog sljedbenika" char(3)              null,
   "Poslovni sistem sljedbenik" bigint               null,
   constraint "PK_POSLOVNI SISTEM" primary key ("Oznaka drzave", Identifikator)
)
go

if exists(select 1 from sys.extended_properties p where
      p.major_id = object_id('"Poslovni sistem"')
  and p.minor_id = (select c.column_id from sys.columns c where c.object_id = p.major_id and c.name = 'Oznaka drzave')
)
begin
   declare @CurrentUser sysname
select @CurrentUser = user_name()
execute sp_dropextendedproperty 'MS_Description', 
   'schema', @CurrentUser, 'table', 'Poslovni sistem', 'column', 'Oznaka drzave'

end


select @CurrentUser = user_name()
execute sp_addextendedproperty 'MS_Description', 
   'https://www.nationsonline.org/oneworld/country_code_list.htm',
   'schema', @CurrentUser, 'table', 'Poslovni sistem', 'column', 'Oznaka drzave'
go

if exists(select 1 from sys.extended_properties p where
      p.major_id = object_id('"Poslovni sistem"')
  and p.minor_id = (select c.column_id from sys.columns c where c.object_id = p.major_id and c.name = 'Oznaka drzave pravnog sljedbenika')
)
begin
   declare @CurrentUser sysname
select @CurrentUser = user_name()
execute sp_dropextendedproperty 'MS_Description', 
   'schema', @CurrentUser, 'table', 'Poslovni sistem', 'column', 'Oznaka drzave pravnog sljedbenika'

end


select @CurrentUser = user_name()
execute sp_addextendedproperty 'MS_Description', 
   'https://www.nationsonline.org/oneworld/country_code_list.htm',
   'schema', @CurrentUser, 'table', 'Poslovni sistem', 'column', 'Oznaka drzave pravnog sljedbenika'
go

/*==============================================================*/
/* Index: "Drava poslovnog sistema_FK"                         */
/*==============================================================*/




create nonclustered index "Drava poslovnog sistema_FK" on "Poslovni sistem" ("Oznaka drzave" ASC)
go

/*==============================================================*/
/* Index: "Pravni sljedbenik_FK"                                */
/*==============================================================*/




create nonclustered index "Pravni sljedbenik_FK" on "Poslovni sistem" ("Oznaka drzave pravnog sljedbenika" ASC,
  "Poslovni sistem sljedbenik" ASC)
go

/*==============================================================*/
/* Index: "Sjedište poslovnog sistema_FK"                       */
/*==============================================================*/




create nonclustered index "Sjedište poslovnog sistema_FK" on "Poslovni sistem" ("Oznaka drzave" ASC,
  "Sjedište poslovnog sistema" ASC)
go

/*==============================================================*/
/* Index: "Tipizacija poslovnog sistema_FK"                     */
/*==============================================================*/




create nonclustered index "Tipizacija poslovnog sistema_FK" on "Poslovni sistem" ("Tip poslovnog sistema" ASC)
go

/*==============================================================*/
/* Table: "Potrebna školska sprema"                             */
/*==============================================================*/
create table "Potrebna školska sprema" (
   "Oznaka drzave"      char(3)              not null,
   "Poslovni sistem"    bigint               not null,
   "Radno mjesto"       numeric(4,0)         not null,
   "Školska sprema"     char(2)              not null,
   Stepen               numeric(1)           not null,
   "Nivo obrazovanja"   smallint             not null,
   constraint "PK_POTREBNA ŠKOLSKA SPREMA" primary key ("Oznaka drzave", "Poslovni sistem", "Radno mjesto", Stepen, "Nivo obrazovanja", "Školska sprema")
)
go

if exists(select 1 from sys.extended_properties p where
      p.major_id = object_id('"Potrebna školska sprema"')
  and p.minor_id = (select c.column_id from sys.columns c where c.object_id = p.major_id and c.name = 'Oznaka drzave')
)
begin
   declare @CurrentUser sysname
select @CurrentUser = user_name()
execute sp_dropextendedproperty 'MS_Description', 
   'schema', @CurrentUser, 'table', 'Potrebna školska sprema', 'column', 'Oznaka drzave'

end


select @CurrentUser = user_name()
execute sp_addextendedproperty 'MS_Description', 
   'https://www.nationsonline.org/oneworld/country_code_list.htm',
   'schema', @CurrentUser, 'table', 'Potrebna školska sprema', 'column', 'Oznaka drzave'
go

/*==============================================================*/
/* Index: "Potrebna školska sprema_FK"                          */
/*==============================================================*/




create nonclustered index "Potrebna školska sprema_FK" on "Potrebna školska sprema" (Stepen ASC,
  "Nivo obrazovanja" ASC,
  "Školska sprema" ASC)
go

/*==============================================================*/
/* Index: "Školska sprema za radno mjesto_FK"                   */
/*==============================================================*/




create nonclustered index "Školska sprema za radno mjesto_FK" on "Potrebna školska sprema" ("Oznaka drzave" ASC,
  "Poslovni sistem" ASC,
  "Radno mjesto" ASC)
go

/*==============================================================*/
/* Table: "Potrebne spreme"                                     */
/*==============================================================*/
create table "Potrebne spreme" (
   Drava               char(3)              not null,
   Zanimanje            int                  not null,
   "Školska sprema"     char(2)              not null,
   Stepen               numeric(1)           not null,
   "Nivo obrazovanja"   smallint             not null,
   constraint "PK_POTREBNE SPREME" primary key (Stepen, "Nivo obrazovanja", "Školska sprema", Drava, Zanimanje)
)
go

if exists(select 1 from sys.extended_properties p where
      p.major_id = object_id('"Potrebne spreme"')
  and p.minor_id = (select c.column_id from sys.columns c where c.object_id = p.major_id and c.name = 'Drava')
)
begin
   declare @CurrentUser sysname
select @CurrentUser = user_name()
execute sp_dropextendedproperty 'MS_Description', 
   'schema', @CurrentUser, 'table', 'Potrebne spreme', 'column', 'Drava'

end


select @CurrentUser = user_name()
execute sp_addextendedproperty 'MS_Description', 
   'https://www.nationsonline.org/oneworld/country_code_list.htm',
   'schema', @CurrentUser, 'table', 'Potrebne spreme', 'column', 'Drava'
go

/*==============================================================*/
/* Index: "Potrebne spreme_FK"                                  */
/*==============================================================*/




create nonclustered index "Potrebne spreme_FK" on "Potrebne spreme" (Stepen ASC,
  "Nivo obrazovanja" ASC,
  "Školska sprema" ASC)
go

/*==============================================================*/
/* Index: "Potrebne spreme2_FK"                                 */
/*==============================================================*/




create nonclustered index "Potrebne spreme2_FK" on "Potrebne spreme" (Drava ASC,
  Zanimanje ASC)
go

/*==============================================================*/
/* Table: "Potrosnja resursa"                                   */
/*==============================================================*/
create table "Potrosnja resursa" (
   Identifikator        int                  identity,
   Sifra                char(5)              not null,
   Datum                datetime             not null,
   Kolicina             int                  not null,
   constraint "PK_POTROSNJA RESURSA" primary key (Identifikator)
)
go

/*==============================================================*/
/* Index: "Potrosnja resursa_FK"                                */
/*==============================================================*/




create nonclustered index "Potrosnja resursa_FK" on "Potrosnja resursa" (Sifra ASC)
go

/*==============================================================*/
/* Table: "Potrošni materijalni resurs"                         */
/*==============================================================*/
create table "Potrošni materijalni resurs" (
   Sifra                char(5)              not null,
   "Poslovni saradnik"  int                  null,
   "Poslovni sistem"    bigint               null,
   "Rb evidencije odgovornog lica" int                  null,
   "Identifikator ugovora" int                  null,
   "Identifikator nabavke" int                  null,
   "Identifikator tipa potrosnog resursa" char(5)              not null,
   "Oznaka drzave"      char(3)              null,
   Naziv                varchar(30)          not null,
   Opis                 varchar(150)         null,
   Kolicina             int                  null,
   constraint "PK_POTROŠNI MATERIJALNI RESURS" primary key (Sifra)
)
go

if exists(select 1 from sys.extended_properties p where
      p.major_id = object_id('"Potrošni materijalni resurs"')
  and p.minor_id = (select c.column_id from sys.columns c where c.object_id = p.major_id and c.name = 'Oznaka drzave')
)
begin
   declare @CurrentUser sysname
select @CurrentUser = user_name()
execute sp_dropextendedproperty 'MS_Description', 
   'schema', @CurrentUser, 'table', 'Potrošni materijalni resurs', 'column', 'Oznaka drzave'

end


select @CurrentUser = user_name()
execute sp_addextendedproperty 'MS_Description', 
   'https://www.nationsonline.org/oneworld/country_code_list.htm',
   'schema', @CurrentUser, 'table', 'Potrošni materijalni resurs', 'column', 'Oznaka drzave'
go

/*==============================================================*/
/* Index: "Nabavljen potrosni resurs_FK"                        */
/*==============================================================*/




create nonclustered index "Nabavljen potrosni resurs_FK" on "Potrošni materijalni resurs" ("Poslovni saradnik" ASC,
  "Oznaka drzave" ASC,
  "Poslovni sistem" ASC,
  "Rb evidencije odgovornog lica" ASC,
  "Identifikator ugovora" ASC,
  "Identifikator nabavke" ASC)
go

/*==============================================================*/
/* Index: "Resurs pripada sistemu_FK"                           */
/*==============================================================*/




create nonclustered index "Resurs pripada sistemu_FK" on "Potrošni materijalni resurs" ("Oznaka drzave" ASC,
  "Poslovni sistem" ASC)
go

/*==============================================================*/
/* Index: "Tipizacija potrosnog resursa_FK"                     */
/*==============================================================*/




create nonclustered index "Tipizacija potrosnog resursa_FK" on "Potrošni materijalni resurs" ("Identifikator tipa potrosnog resursa" ASC)
go

/*==============================================================*/
/* Table: "Povezana sa"                                         */
/*==============================================================*/
create table "Povezana sa" (
   Tab_Dr_Oznaka       char(3)              not null,
   Tab_Pos_Identifikator bigint               not null,
   Tab_Identifikator    bigint               not null,
   Dr_Oznaka           char(3)              not null,
   Pos_Identifikator    bigint               not null,
   Identifikator        bigint               not null,
   "Oznaka drzave"      char(3)              not null,
   "Poslovni sistem"    bigint               not null,
   Tabela               bigint               not null,
   "Povezana tabela"    bigint               not null,
   constraint "PK_POVEZANA SA" primary key (Tab_Dr_Oznaka, Tab_Pos_Identifikator, Tab_Identifikator, Dr_Oznaka, Pos_Identifikator, Identifikator, Tabela, "Oznaka drzave", "Poslovni sistem", "Povezana tabela")
)
go

/*==============================================================*/
/* Index: Tabela_FK                                             */
/*==============================================================*/




create nonclustered index Tabela_FK on "Povezana sa" ("Oznaka drzave" ASC,
  "Poslovni sistem" ASC,
  Tabela ASC)
go

/*==============================================================*/
/* Index: "Povezana tabela_FK"                                  */
/*==============================================================*/




create nonclustered index "Povezana tabela_FK" on "Povezana sa" ("Oznaka drzave" ASC,
  "Poslovni sistem" ASC,
  "Povezana tabela" ASC)
go

/*==============================================================*/
/* Table: "Pravni nasljednik"                                   */
/*==============================================================*/
create table "Pravni nasljednik" (
   Nasljednica          char(3)              not null,
   Nasljedena           char(3)              not null,
   constraint "PK_PRAVNI NASLJEDNIK" primary key (Nasljedena, Nasljednica)
)
go

if exists(select 1 from sys.extended_properties p where
      p.major_id = object_id('"Pravni nasljednik"')
  and p.minor_id = (select c.column_id from sys.columns c where c.object_id = p.major_id and c.name = 'Nasljednica')
)
begin
   declare @CurrentUser sysname
select @CurrentUser = user_name()
execute sp_dropextendedproperty 'MS_Description', 
   'schema', @CurrentUser, 'table', 'Pravni nasljednik', 'column', 'Nasljednica'

end


select @CurrentUser = user_name()
execute sp_addextendedproperty 'MS_Description', 
   'https://www.nationsonline.org/oneworld/country_code_list.htm',
   'schema', @CurrentUser, 'table', 'Pravni nasljednik', 'column', 'Nasljednica'
go

if exists(select 1 from sys.extended_properties p where
      p.major_id = object_id('"Pravni nasljednik"')
  and p.minor_id = (select c.column_id from sys.columns c where c.object_id = p.major_id and c.name = 'Nasljedena')
)
begin
   declare @CurrentUser sysname
select @CurrentUser = user_name()
execute sp_dropextendedproperty 'MS_Description', 
   'schema', @CurrentUser, 'table', 'Pravni nasljednik', 'column', 'Nasljedena'

end


select @CurrentUser = user_name()
execute sp_addextendedproperty 'MS_Description', 
   'https://www.nationsonline.org/oneworld/country_code_list.htm',
   'schema', @CurrentUser, 'table', 'Pravni nasljednik', 'column', 'Nasljedena'
go

/*==============================================================*/
/* Index: "Drava pravni nasljednik_FK"                         */
/*==============================================================*/




create nonclustered index "Drava pravni nasljednik_FK" on "Pravni nasljednik" (Nasljednica ASC)
go

/*==============================================================*/
/* Index: "Nasljedena drava_FK"                                */
/*==============================================================*/




create nonclustered index "Nasljedena drava_FK" on "Pravni nasljednik" (Nasljedena ASC)
go

/*==============================================================*/
/* Table: "Pravo na podsistem"                                  */
/*==============================================================*/
create table "Pravo na podsistem" (
   Sis_Dr_Oznaka       char(3)              not null,
   Pos_Identifikator    bigint               not null,
   "Oznaka drzave"      char(3)              not null,
   "Poslovni sistem"    bigint               not null,
   Sistem               bigint               not null,
   Rola                 char(2)              not null,
   Pristup              bit                  not null,
   constraint "PK_PRAVO NA PODSISTEM" primary key (Sis_Dr_Oznaka, Pos_Identifikator, Sistem, "Oznaka drzave", "Poslovni sistem", Rola)
)
go

if exists(select 1 from sys.extended_properties p where
      p.major_id = object_id('"Pravo na podsistem"')
  and p.minor_id = (select c.column_id from sys.columns c where c.object_id = p.major_id and c.name = 'Oznaka drzave')
)
begin
   declare @CurrentUser sysname
select @CurrentUser = user_name()
execute sp_dropextendedproperty 'MS_Description', 
   'schema', @CurrentUser, 'table', 'Pravo na podsistem', 'column', 'Oznaka drzave'

end


select @CurrentUser = user_name()
execute sp_addextendedproperty 'MS_Description', 
   'https://www.nationsonline.org/oneworld/country_code_list.htm',
   'schema', @CurrentUser, 'table', 'Pravo na podsistem', 'column', 'Oznaka drzave'
go

/*==============================================================*/
/* Index: "Sistem pripada roli_FK"                              */
/*==============================================================*/




create nonclustered index "Sistem pripada roli_FK" on "Pravo na podsistem" ("Oznaka drzave" ASC,
  "Poslovni sistem" ASC,
  Sistem ASC)
go

/*==============================================================*/
/* Index: "Rola obuhvata sistem_FK"                             */
/*==============================================================*/




create nonclustered index "Rola obuhvata sistem_FK" on "Pravo na podsistem" ("Oznaka drzave" ASC,
  "Poslovni sistem" ASC,
  Rola ASC)
go

/*==============================================================*/
/* Table: "Predefinisane role radnih mjesta"                    */
/*==============================================================*/
create table "Predefinisane role radnih mjesta" (
   "Oznaka drzave"      char(3)              not null,
   "Poslovni sistem"    bigint               not null,
   "Radno mjesto"       numeric(4,0)         not null,
   "Oznaka role"        char(2)              not null,
   constraint "PK_PREDEFINISANE ROLE RADNIH M" primary key ("Oznaka drzave", "Poslovni sistem", "Oznaka role", "Radno mjesto")
)
go

if exists(select 1 from sys.extended_properties p where
      p.major_id = object_id('"Predefinisane role radnih mjesta"')
  and p.minor_id = (select c.column_id from sys.columns c where c.object_id = p.major_id and c.name = 'Oznaka drzave')
)
begin
   declare @CurrentUser sysname
select @CurrentUser = user_name()
execute sp_dropextendedproperty 'MS_Description', 
   'schema', @CurrentUser, 'table', 'Predefinisane role radnih mjesta', 'column', 'Oznaka drzave'

end


select @CurrentUser = user_name()
execute sp_addextendedproperty 'MS_Description', 
   'https://www.nationsonline.org/oneworld/country_code_list.htm',
   'schema', @CurrentUser, 'table', 'Predefinisane role radnih mjesta', 'column', 'Oznaka drzave'
go

/*==============================================================*/
/* Index: "Predefinisane role radnih mjesta_FK"                 */
/*==============================================================*/




create nonclustered index "Predefinisane role radnih mjesta_FK" on "Predefinisane role radnih mjesta" ("Oznaka drzave" ASC,
  "Poslovni sistem" ASC,
  "Oznaka role" ASC)
go

/*==============================================================*/
/* Index: "Predefinisane role radnih mjesta2_FK"                */
/*==============================================================*/




create nonclustered index "Predefinisane role radnih mjesta2_FK" on "Predefinisane role radnih mjesta" ("Oznaka drzave" ASC,
  "Poslovni sistem" ASC,
  "Radno mjesto" ASC)
go

/*==============================================================*/
/* Table: "Pripada roli"                                        */
/*==============================================================*/
create table "Pripada roli" (
   "Oznaka drzave"      char(3)              not null,
   "Poslovni sistem"    bigint               not null,
   "Oznaka role"        char(2)              not null,
   Korisnik             varchar(30)          not null,
   Identifikator        bigint               identity,
   Od                   datetime             not null,
   Do                   datetime             null,
   constraint "PK_PRIPADA ROLI" primary key ("Oznaka drzave", "Poslovni sistem", Korisnik, "Oznaka role", Identifikator)
)
go

if exists(select 1 from sys.extended_properties p where
      p.major_id = object_id('"Pripada roli"')
  and p.minor_id = (select c.column_id from sys.columns c where c.object_id = p.major_id and c.name = 'Oznaka drzave')
)
begin
   declare @CurrentUser sysname
select @CurrentUser = user_name()
execute sp_dropextendedproperty 'MS_Description', 
   'schema', @CurrentUser, 'table', 'Pripada roli', 'column', 'Oznaka drzave'

end


select @CurrentUser = user_name()
execute sp_addextendedproperty 'MS_Description', 
   'https://www.nationsonline.org/oneworld/country_code_list.htm',
   'schema', @CurrentUser, 'table', 'Pripada roli', 'column', 'Oznaka drzave'
go

/*==============================================================*/
/* Index: "Ko je u grupi_FK"                                    */
/*==============================================================*/




create nonclustered index "Ko je u grupi_FK" on "Pripada roli" ("Oznaka drzave" ASC,
  "Poslovni sistem" ASC,
  "Oznaka role" ASC)
go

/*==============================================================*/
/* Index: "Svrstan u grupu_FK"                                  */
/*==============================================================*/




create nonclustered index "Svrstan u grupu_FK" on "Pripada roli" ("Oznaka drzave" ASC,
  "Poslovni sistem" ASC,
  Korisnik ASC)
go

/*==============================================================*/
/* Table: Prodaja                                               */
/*==============================================================*/
create table Prodaja (
   Identifikator        int                  identity,
   "Identifikator metode placanja" int                  not null,
   "Oznaka drzave"      char(3)              not null,
   "Poslovni sistem"    bigint               not null,
   "Rb evidencije prodavca" int                  not null,
   "Poslovni saradnik"  int                  null,
   "Datum i vrijeme prodaje" datetime             not null,
   "Ukupan iznos bez PDV" float                not null,
   "Ukupan iznos sa PDV" float                not null,
   constraint PK_PRODAJA primary key (Identifikator)
)
go

if exists(select 1 from sys.extended_properties p where
      p.major_id = object_id('Prodaja')
  and p.minor_id = (select c.column_id from sys.columns c where c.object_id = p.major_id and c.name = 'Oznaka drzave')
)
begin
   declare @CurrentUser sysname
select @CurrentUser = user_name()
execute sp_dropextendedproperty 'MS_Description', 
   'schema', @CurrentUser, 'table', 'Prodaja', 'column', 'Oznaka drzave'

end


select @CurrentUser = user_name()
execute sp_addextendedproperty 'MS_Description', 
   'https://www.nationsonline.org/oneworld/country_code_list.htm',
   'schema', @CurrentUser, 'table', 'Prodaja', 'column', 'Oznaka drzave'
go

/*==============================================================*/
/* Index: "Izvrsena metoda placanja_FK"                         */
/*==============================================================*/




create nonclustered index "Izvrsena metoda placanja_FK" on Prodaja ("Identifikator metode placanja" ASC)
go

/*==============================================================*/
/* Index: "Prodaja poslovnom saradniku_FK"                      */
/*==============================================================*/




create nonclustered index "Prodaja poslovnom saradniku_FK" on Prodaja ("Poslovni saradnik" ASC)
go

/*==============================================================*/
/* Index: "Zaposleni izvrsio prodaju_FK"                        */
/*==============================================================*/




create nonclustered index "Zaposleni izvrsio prodaju_FK" on Prodaja ("Oznaka drzave" ASC,
  "Poslovni sistem" ASC,
  "Rb evidencije prodavca" ASC)
go

/*==============================================================*/
/* Table: "Radna mjesta u organizacionoj jedinici"              */
/*==============================================================*/
create table "Radna mjesta u organizacionoj jedinici" (
   Identifikator        int                  identity,
   "Identifikator organizacione jedinice" numeric(4)           not null,
   "Identifikator poslovnog sistema" bigint               not null,
   "Identifikator kataloga" numeric(4,0)         not null,
   "Oznaka drzave"      char(3)              not null,
   Od                   datetime             not null,
   Do                   datetime             null,
   constraint "PK_RADNA MJESTA U ORGANIZACION" primary key ("Oznaka drzave", "Identifikator kataloga", "Identifikator poslovnog sistema", "Identifikator organizacione jedinice", Identifikator)
)
go

if exists(select 1 from sys.extended_properties p where
      p.major_id = object_id('"Radna mjesta u organizacionoj jedinici"')
  and p.minor_id = (select c.column_id from sys.columns c where c.object_id = p.major_id and c.name = 'Oznaka drzave')
)
begin
   declare @CurrentUser sysname
select @CurrentUser = user_name()
execute sp_dropextendedproperty 'MS_Description', 
   'schema', @CurrentUser, 'table', 'Radna mjesta u organizacionoj jedinici', 'column', 'Oznaka drzave'

end


select @CurrentUser = user_name()
execute sp_addextendedproperty 'MS_Description', 
   'https://www.nationsonline.org/oneworld/country_code_list.htm',
   'schema', @CurrentUser, 'table', 'Radna mjesta u organizacionoj jedinici', 'column', 'Oznaka drzave'
go

/*==============================================================*/
/* Index: "Organizaciona jedinica sadri radno mjesto_FK"       */
/*==============================================================*/




create nonclustered index "Organizaciona jedinica sadri radno mjesto_FK" on "Radna mjesta u organizacionoj jedinici" ("Identifikator poslovnog sistema" ASC,
  "Identifikator organizacione jedinice" ASC,
  "Oznaka drzave" ASC)
go

/*==============================================================*/
/* Index: "Radno mjesto unutar organizacione jedinice_FK"       */
/*==============================================================*/




create nonclustered index "Radno mjesto unutar organizacione jedinice_FK" on "Radna mjesta u organizacionoj jedinici" ("Oznaka drzave" ASC,
  "Identifikator poslovnog sistema" ASC,
  "Identifikator kataloga" ASC)
go

/*==============================================================*/
/* Table: "Raspored backupa"                                    */
/*==============================================================*/
create table "Raspored backupa" (
   Identifikator        int                  identity,
   "Identifikator ucestalosti backupa" int                  null,
   Opis                 varchar(200)         not null,
   "Vrijeme izvrsavanja" datetime             not null,
   constraint "PK_RASPORED BACKUPA" primary key (Identifikator)
)
go

/*==============================================================*/
/* Index: "Ucestalost backupa_FK"                               */
/*==============================================================*/




create nonclustered index "Ucestalost backupa_FK" on "Raspored backupa" ("Identifikator ucestalosti backupa" ASC)
go

/*==============================================================*/
/* Table: "Raspored na radna mjesta"                            */
/*==============================================================*/
create table "Raspored na radna mjesta" (
   "Redni broj"         numeric(4,0)         identity,
   "Oznaka drzave"      char(3)              not null,
   "Poslovni sistem"    bigint               not null,
   Zaposleni            int                  not null,
   "Organizaciona jedinica" numeric(4)           null,
   "Vrsta radnog odnosa" char(2)              not null,
   "Radno mjesto"       numeric(4,0)         not null,
   Od                   datetime             not null,
   Do                   datetime             null,
   "Sta godina"        numeric(2)           not null,
   "Sta mjeseci"       numeric(2)           not null,
   "Sta dana"          numeric(2)           not null,
   constraint "PK_RASPORED NA RADNA MJESTA" primary key ("Poslovni sistem", Zaposleni, "Redni broj", "Oznaka drzave")
)
go

if exists(select 1 from sys.extended_properties p where
      p.major_id = object_id('"Raspored na radna mjesta"')
  and p.minor_id = (select c.column_id from sys.columns c where c.object_id = p.major_id and c.name = 'Oznaka drzave')
)
begin
   declare @CurrentUser sysname
select @CurrentUser = user_name()
execute sp_dropextendedproperty 'MS_Description', 
   'schema', @CurrentUser, 'table', 'Raspored na radna mjesta', 'column', 'Oznaka drzave'

end


select @CurrentUser = user_name()
execute sp_addextendedproperty 'MS_Description', 
   'https://www.nationsonline.org/oneworld/country_code_list.htm',
   'schema', @CurrentUser, 'table', 'Raspored na radna mjesta', 'column', 'Oznaka drzave'
go

/*==============================================================*/
/* Index: "Kadrovi u organizacionoj jedinici_FK"                */
/*==============================================================*/




create nonclustered index "Kadrovi u organizacionoj jedinici_FK" on "Raspored na radna mjesta" ("Poslovni sistem" ASC,
  "Organizaciona jedinica" ASC,
  "Oznaka drzave" ASC)
go

/*==============================================================*/
/* Index: "Raspored zaposlenih_FK"                              */
/*==============================================================*/




create nonclustered index "Raspored zaposlenih_FK" on "Raspored na radna mjesta" ("Oznaka drzave" ASC,
  "Poslovni sistem" ASC,
  "Radno mjesto" ASC)
go

/*==============================================================*/
/* Index: "Raspored zaposlenog_FK"                              */
/*==============================================================*/




create nonclustered index "Raspored zaposlenog_FK" on "Raspored na radna mjesta" ("Oznaka drzave" ASC,
  "Poslovni sistem" ASC,
  Zaposleni ASC)
go

/*==============================================================*/
/* Index: "Tipizacija radnog odnosa_FK"                         */
/*==============================================================*/




create nonclustered index "Tipizacija radnog odnosa_FK" on "Raspored na radna mjesta" ("Vrsta radnog odnosa" ASC)
go

/*==============================================================*/
/* Table: Recept                                                */
/*==============================================================*/
create table Recept (
   Identifikator        int                  identity,
   "Broj recepta"       varchar(50)          not null,
   "Datum izdavanja"    datetime             not null,
   "Datum vazenja"      datetime             not null,
   "Ime pacijenta"      varchar(70)          not null,
   "Kontakt informacije pacijenta" varchar(50)          not null,
   "Ime doktora"        varchar(70)          not null,
   "Kontakt informacije doktora" varchar(50)          not null,
   "Maksimalne obnove"  int                  not null,
   "Trenutne obnove"    int                  not null,
   Napomene             varchar(150)         null,
   constraint PK_RECEPT primary key (Identifikator)
)
go

/*==============================================================*/
/* Table: Region                                                */
/*==============================================================*/
create table Region (
   "Tip regiona"        char(1)              not null,
   "Oznaka regiona"     smallint             not null,
   "Naziv regiona"      varchar(120)         not null,
   "Pripada dravi"     char(3)              null,
   "Oznaka drzave"      char(3)              null,
   "Administrativno sjedište" int                  null,
   constraint PK_REGION primary key ("Tip regiona", "Oznaka regiona")
)
go

if exists(select 1 from sys.extended_properties p where
      p.major_id = object_id('Region')
  and p.minor_id = (select c.column_id from sys.columns c where c.object_id = p.major_id and c.name = 'Pripada dravi')
)
begin
   declare @CurrentUser sysname
select @CurrentUser = user_name()
execute sp_dropextendedproperty 'MS_Description', 
   'schema', @CurrentUser, 'table', 'Region', 'column', 'Pripada dravi'

end


select @CurrentUser = user_name()
execute sp_addextendedproperty 'MS_Description', 
   'https://www.nationsonline.org/oneworld/country_code_list.htm',
   'schema', @CurrentUser, 'table', 'Region', 'column', 'Pripada dravi'
go

if exists(select 1 from sys.extended_properties p where
      p.major_id = object_id('Region')
  and p.minor_id = (select c.column_id from sys.columns c where c.object_id = p.major_id and c.name = 'Oznaka drzave')
)
begin
   declare @CurrentUser sysname
select @CurrentUser = user_name()
execute sp_dropextendedproperty 'MS_Description', 
   'schema', @CurrentUser, 'table', 'Region', 'column', 'Oznaka drzave'

end


select @CurrentUser = user_name()
execute sp_addextendedproperty 'MS_Description', 
   'https://www.nationsonline.org/oneworld/country_code_list.htm',
   'schema', @CurrentUser, 'table', 'Region', 'column', 'Oznaka drzave'
go

/*==============================================================*/
/* Index: "Tipizacija regiona_FK"                               */
/*==============================================================*/




create nonclustered index "Tipizacija regiona_FK" on Region ("Tip regiona" ASC)
go

/*==============================================================*/
/* Index: "Maticna drava_FK"                                   */
/*==============================================================*/




create nonclustered index "Maticna drava_FK" on Region ("Pripada dravi" ASC)
go

/*==============================================================*/
/* Index: "Administrativno sjedište_FK"                         */
/*==============================================================*/




create nonclustered index "Administrativno sjedište_FK" on Region ("Oznaka drzave" ASC,
  "Administrativno sjedište" ASC)
go

/*==============================================================*/
/* Table: "Registar zaposlenih"                                 */
/*==============================================================*/
create table "Registar zaposlenih" (
   "Redni broj evidencije" int                  identity,
   "Oznaka drzave"      char(3)              not null,
   "Poslovni sistem"    bigint               not null,
   Prezime              varchar(60)          not null,
   "Ime roditelja"      varchar(60)          null,
   Ime                  varchar(60)          not null,
   Pol                  char(1)              not null default ''
      constraint CKC_POL_REGISTAR check (Pol in ('M','','N')),
   "Maticni broj"       varchar(13)          null,
   constraint "PK_REGISTAR ZAPOSLENIH" primary key ("Oznaka drzave", "Poslovni sistem", "Redni broj evidencije")
)
go

if exists(select 1 from sys.extended_properties p where
      p.major_id = object_id('"Registar zaposlenih"')
  and p.minor_id = (select c.column_id from sys.columns c where c.object_id = p.major_id and c.name = 'Oznaka drzave')
)
begin
   declare @CurrentUser sysname
select @CurrentUser = user_name()
execute sp_dropextendedproperty 'MS_Description', 
   'schema', @CurrentUser, 'table', 'Registar zaposlenih', 'column', 'Oznaka drzave'

end


select @CurrentUser = user_name()
execute sp_addextendedproperty 'MS_Description', 
   'https://www.nationsonline.org/oneworld/country_code_list.htm',
   'schema', @CurrentUser, 'table', 'Registar zaposlenih', 'column', 'Oznaka drzave'
go

/*==============================================================*/
/* Index: Zapošljava_FK                                         */
/*==============================================================*/




create nonclustered index Zapošljava_FK on "Registar zaposlenih" ("Oznaka drzave" ASC,
  "Poslovni sistem" ASC)
go

/*==============================================================*/
/* Table: "Restrikcija atributa"                                */
/*==============================================================*/
create table "Restrikcija atributa" (
   "Oznaka drzave"      char(3)              not null,
   Pos_Identifikator    bigint               not null,
   "Poslovni sistem"    bigint               not null,
   Atribut              bigint               not null,
   Rola                 char(2)              not null,
   Dodavanje            bit                  not null,
   Izmjena              bit                  not null,
   Brisanje             bit                  not null,
   Pretraga             bit                  not null,
   constraint "PK_RESTRIKCIJA ATRIBUTA" primary key ("Oznaka drzave", Pos_Identifikator, "Poslovni sistem", Atribut, Rola)
)
go

/*==============================================================*/
/* Index: "Restrikcija atributa2_FK"                            */
/*==============================================================*/




create nonclustered index "Restrikcija atributa2_FK" on "Restrikcija atributa" ("Oznaka drzave" ASC,
  Atribut ASC,
  "Poslovni sistem" ASC)
go

/*==============================================================*/
/* Index: "Rola obuhvata akcije_FK"                             */
/*==============================================================*/




create nonclustered index "Rola obuhvata akcije_FK" on "Restrikcija atributa" ("Oznaka drzave" ASC,
  Atribut ASC,
  Rola ASC)
go

/*==============================================================*/
/* Table: "Restrikcija nad tabelama"                            */
/*==============================================================*/
create table "Restrikcija nad tabelama" (
   Tab_Dr_Oznaka       char(3)              not null,
   Pos_Identifikator    bigint               not null,
   "Oznaka drzave"      char(3)              not null,
   "Poslovni sistem"    bigint               not null,
   Tabela               bigint               not null,
   Rola                 char(2)              not null,
   Dodavanje            bit                  not null,
   Brisanje             bit                  not null,
   Izmjena              bit                  not null,
   Pretraga             bit                  not null,
   constraint "PK_RESTRIKCIJA NAD TABELAMA" primary key (Tab_Dr_Oznaka, Pos_Identifikator, Tabela, "Oznaka drzave", "Poslovni sistem", Rola)
)
go

if exists(select 1 from sys.extended_properties p where
      p.major_id = object_id('"Restrikcija nad tabelama"')
  and p.minor_id = (select c.column_id from sys.columns c where c.object_id = p.major_id and c.name = 'Oznaka drzave')
)
begin
   declare @CurrentUser sysname
select @CurrentUser = user_name()
execute sp_dropextendedproperty 'MS_Description', 
   'schema', @CurrentUser, 'table', 'Restrikcija nad tabelama', 'column', 'Oznaka drzave'

end


select @CurrentUser = user_name()
execute sp_addextendedproperty 'MS_Description', 
   'https://www.nationsonline.org/oneworld/country_code_list.htm',
   'schema', @CurrentUser, 'table', 'Restrikcija nad tabelama', 'column', 'Oznaka drzave'
go

/*==============================================================*/
/* Index: "Rola obuhvata tabele_FK"                             */
/*==============================================================*/




create nonclustered index "Rola obuhvata tabele_FK" on "Restrikcija nad tabelama" ("Oznaka drzave" ASC,
  "Poslovni sistem" ASC,
  Rola ASC)
go

/*==============================================================*/
/* Index: "Restrikcija nad tabelama2_FK"                        */
/*==============================================================*/




create nonclustered index "Restrikcija nad tabelama2_FK" on "Restrikcija nad tabelama" ("Oznaka drzave" ASC,
  "Poslovni sistem" ASC,
  Tabela ASC)
go

/*==============================================================*/
/* Table: Rola                                                  */
/*==============================================================*/
create table Rola (
   "Oznaka drzave"      char(3)              not null,
   "Poslovni sistem"    bigint               not null,
   "Oznaka role"        char(2)              not null,
   Prioritet            smallint             not null,
   "Naziv role"         varchar(80)          not null,
   Opis                 varchar(1000)        null,
   constraint PK_ROLA primary key ("Oznaka drzave", "Poslovni sistem", "Oznaka role")
)
go

if exists(select 1 from sys.extended_properties p where
      p.major_id = object_id('Rola')
  and p.minor_id = (select c.column_id from sys.columns c where c.object_id = p.major_id and c.name = 'Oznaka drzave')
)
begin
   declare @CurrentUser sysname
select @CurrentUser = user_name()
execute sp_dropextendedproperty 'MS_Description', 
   'schema', @CurrentUser, 'table', 'Rola', 'column', 'Oznaka drzave'

end


select @CurrentUser = user_name()
execute sp_addextendedproperty 'MS_Description', 
   'https://www.nationsonline.org/oneworld/country_code_list.htm',
   'schema', @CurrentUser, 'table', 'Rola', 'column', 'Oznaka drzave'
go

/*==============================================================*/
/* Index: "Role poslovnog sistema_FK"                           */
/*==============================================================*/




create nonclustered index "Role poslovnog sistema_FK" on Rola ("Oznaka drzave" ASC,
  "Poslovni sistem" ASC)
go

/*==============================================================*/
/* Table: "Sadri atribute"                                     */
/*==============================================================*/
create table "Sadri atribute" (
   "Oznaka drzave"      char(3)              not null,
   "Poslovni sistem"    bigint               not null,
   Dr_Oznaka           char(3)              not null,
   Pos_Identifikator    bigint               not null,
   Tabela               bigint               not null,
   Atribut              bigint               not null,
   constraint "PK_SADRI ATRIBUTE" primary key ("Oznaka drzave", "Poslovni sistem", Atribut, Dr_Oznaka, Pos_Identifikator, Tabela)
)
go

/*==============================================================*/
/* Index: "Pripadaju tabeli_FK"                                 */
/*==============================================================*/




create nonclustered index "Pripadaju tabeli_FK" on "Sadri atribute" ("Oznaka drzave" ASC,
  "Poslovni sistem" ASC,
  Atribut ASC)
go

/*==============================================================*/
/* Index: "Sadri atribute2_FK"                                 */
/*==============================================================*/




create nonclustered index "Sadri atribute2_FK" on "Sadri atribute" ("Oznaka drzave" ASC,
  "Poslovni sistem" ASC,
  Tabela ASC)
go

/*==============================================================*/
/* Table: "Sadri podsisteme"                                   */
/*==============================================================*/
create table "Sadri podsisteme" (
   Sis_Dr_Oznaka       char(3)              not null,
   Sis_Pos_Identifikator bigint               not null,
   Sis_Identifikator    bigint               not null,
   Dr_Oznaka           char(3)              not null,
   Pos_Identifikator    bigint               not null,
   Identifikator        bigint               not null,
   "Oznaka drzave"      char(3)              not null,
   "Poslovni sistem"    bigint               not null,
   Sistem               bigint               not null,
   Podsistem            bigint               not null,
   constraint "PK_SADRI PODSISTEME" primary key (Sis_Dr_Oznaka, Sis_Pos_Identifikator, Sis_Identifikator, Dr_Oznaka, Pos_Identifikator, Identifikator, Sistem, "Oznaka drzave", "Poslovni sistem", Podsistem)
)
go

/*==============================================================*/
/* Index: Sistem_FK                                             */
/*==============================================================*/




create nonclustered index Sistem_FK on "Sadri podsisteme" ("Oznaka drzave" ASC,
  "Poslovni sistem" ASC,
  Sistem ASC)
go

/*==============================================================*/
/* Index: Podsistem_FK                                          */
/*==============================================================*/




create nonclustered index Podsistem_FK on "Sadri podsisteme" ("Oznaka drzave" ASC,
  "Poslovni sistem" ASC,
  Podsistem ASC)
go

/*==============================================================*/
/* Table: "Sadri tabele"                                       */
/*==============================================================*/
create table "Sadri tabele" (
   "Oznaka drzave"      char(3)              not null,
   "Poslovni sistem"    bigint               not null,
   Dr_Oznaka           char(3)              not null,
   Pos_Identifikator    bigint               not null,
   Sistem               bigint               not null,
   Tabela               bigint               not null,
   constraint "PK_SADRI TABELE" primary key (Tabela, Dr_Oznaka, Pos_Identifikator, "Oznaka drzave", "Poslovni sistem", Sistem)
)
go

/*==============================================================*/
/* Index: "Sadri tabele2_FK"                                   */
/*==============================================================*/




create nonclustered index "Sadri tabele2_FK" on "Sadri tabele" ("Oznaka drzave" ASC,
  "Poslovni sistem" ASC,
  Sistem ASC)
go

/*==============================================================*/
/* Index: "Pripadaju podsistemu_FK"                             */
/*==============================================================*/




create nonclustered index "Pripadaju podsistemu_FK" on "Sadri tabele" ("Oznaka drzave" ASC,
  "Poslovni sistem" ASC,
  Tabela ASC)
go

/*==============================================================*/
/* Table: "Sastav drava"                                       */
/*==============================================================*/
create table "Sastav drava" (
   "Sloena drava"     char(3)              not null,
   "Drava clanica"     char(3)              not null,
   "Redni broj"         numeric(2,0)         not null,
   Od                   datetime             not null,
   Do                   datetime             null,
   constraint "PK_SASTAV DRAVA" primary key ("Drava clanica", "Sloena drava", "Redni broj")
)
go

if exists(select 1 from sys.extended_properties p where
      p.major_id = object_id('"Sastav drava"')
  and p.minor_id = (select c.column_id from sys.columns c where c.object_id = p.major_id and c.name = 'Sloena drava')
)
begin
   declare @CurrentUser sysname
select @CurrentUser = user_name()
execute sp_dropextendedproperty 'MS_Description', 
   'schema', @CurrentUser, 'table', 'Sastav drava', 'column', 'Sloena drava'

end


select @CurrentUser = user_name()
execute sp_addextendedproperty 'MS_Description', 
   'https://www.nationsonline.org/oneworld/country_code_list.htm',
   'schema', @CurrentUser, 'table', 'Sastav drava', 'column', 'Sloena drava'
go

if exists(select 1 from sys.extended_properties p where
      p.major_id = object_id('"Sastav drava"')
  and p.minor_id = (select c.column_id from sys.columns c where c.object_id = p.major_id and c.name = 'Drava clanica')
)
begin
   declare @CurrentUser sysname
select @CurrentUser = user_name()
execute sp_dropextendedproperty 'MS_Description', 
   'schema', @CurrentUser, 'table', 'Sastav drava', 'column', 'Drava clanica'

end


select @CurrentUser = user_name()
execute sp_addextendedproperty 'MS_Description', 
   'https://www.nationsonline.org/oneworld/country_code_list.htm',
   'schema', @CurrentUser, 'table', 'Sastav drava', 'column', 'Drava clanica'
go

/*==============================================================*/
/* Index: "Sloena drava_FK"                                   */
/*==============================================================*/




create nonclustered index "Sloena drava_FK" on "Sastav drava" ("Sloena drava" ASC)
go

/*==============================================================*/
/* Index: "Drava clanica_FK"                                   */
/*==============================================================*/




create nonclustered index "Drava clanica_FK" on "Sastav drava" ("Drava clanica" ASC)
go

/*==============================================================*/
/* Table: "Sastav regiona"                                      */
/*==============================================================*/
create table "Sastav regiona" (
   "Tip sloenog regiona" char(1)              not null,
   "Sloeni region"     smallint             not null,
   "Tip clana"          char(1)              not null,
   "Region clan"        smallint             not null,
   constraint "PK_SASTAV REGIONA" primary key ("Tip sloenog regiona", "Sloeni region", "Tip clana", "Region clan")
)
go

/*==============================================================*/
/* Index: "Region u sastavu_FK"                                 */
/*==============================================================*/




create nonclustered index "Region u sastavu_FK" on "Sastav regiona" ("Tip clana" ASC,
  "Region clan" ASC)
go

/*==============================================================*/
/* Index: "Sastavljeni region_FK"                               */
/*==============================================================*/




create nonclustered index "Sastavljeni region_FK" on "Sastav regiona" ("Tip sloenog regiona" ASC,
  "Sloeni region" ASC)
go

/*==============================================================*/
/* Table: "Sistem ili podsistem"                                */
/*==============================================================*/
create table "Sistem ili podsistem" (
   "Oznaka drzave"      char(3)              not null,
   "Poslovni sistem"    bigint               not null,
   Identifikator        bigint               not null,
   Naziv                varchar(120)         not null,
   Kod                  varchar(30)          not null,
   constraint "PK_SISTEM ILI PODSISTEM" primary key ("Oznaka drzave", "Poslovni sistem", Identifikator)
)
go

if exists(select 1 from sys.extended_properties p where
      p.major_id = object_id('"Sistem ili podsistem"')
  and p.minor_id = (select c.column_id from sys.columns c where c.object_id = p.major_id and c.name = 'Oznaka drzave')
)
begin
   declare @CurrentUser sysname
select @CurrentUser = user_name()
execute sp_dropextendedproperty 'MS_Description', 
   'schema', @CurrentUser, 'table', 'Sistem ili podsistem', 'column', 'Oznaka drzave'

end


select @CurrentUser = user_name()
execute sp_addextendedproperty 'MS_Description', 
   'https://www.nationsonline.org/oneworld/country_code_list.htm',
   'schema', @CurrentUser, 'table', 'Sistem ili podsistem', 'column', 'Oznaka drzave'
go

/*==============================================================*/
/* Index: "Resursi poslovnog sistema3_FK"                       */
/*==============================================================*/




create nonclustered index "Resursi poslovnog sistema3_FK" on "Sistem ili podsistem" ("Oznaka drzave" ASC,
  "Poslovni sistem" ASC)
go

/*==============================================================*/
/* Table: Sistematizacija                                       */
/*==============================================================*/
create table Sistematizacija (
   Identifikator        int                  identity,
   "Oznaka drzave"      char(3)              not null,
   "Poslovni sistem"    bigint               not null,
   Od                   datetime             not null,
   Do                   datetime             null,
   constraint PK_SISTEMATIZACIJA primary key (Identifikator)
)
go

if exists(select 1 from sys.extended_properties p where
      p.major_id = object_id('Sistematizacija')
  and p.minor_id = (select c.column_id from sys.columns c where c.object_id = p.major_id and c.name = 'Oznaka drzave')
)
begin
   declare @CurrentUser sysname
select @CurrentUser = user_name()
execute sp_dropextendedproperty 'MS_Description', 
   'schema', @CurrentUser, 'table', 'Sistematizacija', 'column', 'Oznaka drzave'

end


select @CurrentUser = user_name()
execute sp_addextendedproperty 'MS_Description', 
   'https://www.nationsonline.org/oneworld/country_code_list.htm',
   'schema', @CurrentUser, 'table', 'Sistematizacija', 'column', 'Oznaka drzave'
go

/*==============================================================*/
/* Index: "Sistematizacija sistema_FK"                          */
/*==============================================================*/




create nonclustered index "Sistematizacija sistema_FK" on Sistematizacija ("Oznaka drzave" ASC,
  "Poslovni sistem" ASC)
go

/*==============================================================*/
/* Table: "Sloena organizaciona jedinica"                      */
/*==============================================================*/
create table "Sloena organizaciona jedinica" (
   "Oznaka drzave"      char(3)              not null,
   "Identifikator poslovnog sistema" bigint               not null,
   "Sloena jedinica"   numeric(4)           not null,
   "Jedinica u sastavu" numeric(4)           not null,
   constraint "PK_SLOENA ORGANIZACIONA JEDIN" primary key ("Sloena jedinica", "Oznaka drzave", "Identifikator poslovnog sistema", "Jedinica u sastavu")
)
go

if exists(select 1 from sys.extended_properties p where
      p.major_id = object_id('"Sloena organizaciona jedinica"')
  and p.minor_id = (select c.column_id from sys.columns c where c.object_id = p.major_id and c.name = 'Oznaka drzave')
)
begin
   declare @CurrentUser sysname
select @CurrentUser = user_name()
execute sp_dropextendedproperty 'MS_Description', 
   'schema', @CurrentUser, 'table', 'Sloena organizaciona jedinica', 'column', 'Oznaka drzave'

end


select @CurrentUser = user_name()
execute sp_addextendedproperty 'MS_Description', 
   'https://www.nationsonline.org/oneworld/country_code_list.htm',
   'schema', @CurrentUser, 'table', 'Sloena organizaciona jedinica', 'column', 'Oznaka drzave'
go

/*==============================================================*/
/* Index: "Organizaciona jedinica u sastavu_FK"                 */
/*==============================================================*/




create nonclustered index "Organizaciona jedinica u sastavu_FK" on "Sloena organizaciona jedinica" ("Identifikator poslovnog sistema" ASC,
  "Jedinica u sastavu" ASC,
  "Oznaka drzave" ASC)
go

/*==============================================================*/
/* Index: "Maticna organizaciona jedinica_FK"                   */
/*==============================================================*/




create nonclustered index "Maticna organizaciona jedinica_FK" on "Sloena organizaciona jedinica" ("Identifikator poslovnog sistema" ASC,
  "Sloena jedinica" ASC,
  "Oznaka drzave" ASC)
go

/*==============================================================*/
/* Table: "Sloeni poslovni sistem"                             */
/*==============================================================*/
create table "Sloeni poslovni sistem" (
   "Oznaka maticne drzave" char(3)              not null,
   "Maticni poslovni sistem" bigint               not null,
   "Oznaka drzave"      char(3)              not null,
   "Poslovni sistem clanica" bigint               not null,
   "Redni broj"         numeric(1)           not null,
   "Tip sloenog poslovnog sistema" char(1)              not null,
   Od                   datetime             not null,
   Do                   datetime             null,
   constraint "PK_SLOENI POSLOVNI SISTEM" primary key ("Oznaka maticne drzave", "Maticni poslovni sistem", "Oznaka drzave", "Poslovni sistem clanica", "Redni broj")
)
go

if exists(select 1 from sys.extended_properties p where
      p.major_id = object_id('"Sloeni poslovni sistem"')
  and p.minor_id = (select c.column_id from sys.columns c where c.object_id = p.major_id and c.name = 'Oznaka maticne drzave')
)
begin
   declare @CurrentUser sysname
select @CurrentUser = user_name()
execute sp_dropextendedproperty 'MS_Description', 
   'schema', @CurrentUser, 'table', 'Sloeni poslovni sistem', 'column', 'Oznaka maticne drzave'

end


select @CurrentUser = user_name()
execute sp_addextendedproperty 'MS_Description', 
   'https://www.nationsonline.org/oneworld/country_code_list.htm',
   'schema', @CurrentUser, 'table', 'Sloeni poslovni sistem', 'column', 'Oznaka maticne drzave'
go

if exists(select 1 from sys.extended_properties p where
      p.major_id = object_id('"Sloeni poslovni sistem"')
  and p.minor_id = (select c.column_id from sys.columns c where c.object_id = p.major_id and c.name = 'Oznaka drzave')
)
begin
   declare @CurrentUser sysname
select @CurrentUser = user_name()
execute sp_dropextendedproperty 'MS_Description', 
   'schema', @CurrentUser, 'table', 'Sloeni poslovni sistem', 'column', 'Oznaka drzave'

end


select @CurrentUser = user_name()
execute sp_addextendedproperty 'MS_Description', 
   'https://www.nationsonline.org/oneworld/country_code_list.htm',
   'schema', @CurrentUser, 'table', 'Sloeni poslovni sistem', 'column', 'Oznaka drzave'
go

/*==============================================================*/
/* Index: "Maticni poslovni sistem_FK"                          */
/*==============================================================*/




create nonclustered index "Maticni poslovni sistem_FK" on "Sloeni poslovni sistem" ("Oznaka maticne drzave" ASC,
  "Maticni poslovni sistem" ASC)
go

/*==============================================================*/
/* Index: "Sistem u sastavu_FK"                                 */
/*==============================================================*/




create nonclustered index "Sistem u sastavu_FK" on "Sloeni poslovni sistem" ("Oznaka drzave" ASC,
  "Poslovni sistem clanica" ASC)
go

/*==============================================================*/
/* Index: "Tipizacija sloenog poslovnog sistema_FK"            */
/*==============================================================*/




create nonclustered index "Tipizacija sloenog poslovnog sistema_FK" on "Sloeni poslovni sistem" ("Tip sloenog poslovnog sistema" ASC)
go

/*==============================================================*/
/* Table: "Status backupa"                                      */
/*==============================================================*/
create table "Status backupa" (
   Identifikator        int                  not null,
   Naziv                varchar(200)         not null,
   Opis                 varchar(200)         null,
   constraint "PK_STATUS BACKUPA" primary key (Identifikator)
)
go

/*==============================================================*/
/* Table: "Status nabavke"                                      */
/*==============================================================*/
create table "Status nabavke" (
   Identifikator        int                  not null,
   Naziv                varchar(50)          not null,
   Opis                 varchar(150)         null,
   constraint "PK_STATUS NABAVKE" primary key (Identifikator)
)
go

/*==============================================================*/
/* Table: "Status nabavke lijeka"                               */
/*==============================================================*/
create table "Status nabavke lijeka" (
   Identifikator        int                  not null,
   Naziv                varchar(50)          not null,
   Opis                 varchar(150)         null,
   constraint "PK_STATUS NABAVKE LIJEKA" primary key (Identifikator)
)
go

/*==============================================================*/
/* Table: "Status ugovora"                                      */
/*==============================================================*/
create table "Status ugovora" (
   Identifikator        int                  not null,
   Naziv                varchar(50)          not null,
   Opis                 varchar(150)         null,
   constraint "PK_STATUS UGOVORA" primary key (Identifikator)
)
go

/*==============================================================*/
/* Table: "Stavka maloprodaje"                                  */
/*==============================================================*/
create table "Stavka maloprodaje" (
   Identifikator        int                  identity,
   "Identifikator prodaje" int                  not null,
   "Identifikator lijeka" int                  not null,
   "Identifikator lijeka u poslovnici" int                  not null,
   "Identifikator poslovnog sistema" bigint               not null,
   "Identifikator organizacione jedinice" numeric(4)           not null,
   "Oznaka drzave"      char(3)              not null,
   "Kolicina prodatog lijeka" int                  not null,
   "Ukupan iznos"       float                not null,
   constraint "PK_STAVKA MALOPRODAJE" primary key ("Identifikator prodaje", "Identifikator lijeka", "Identifikator poslovnog sistema", "Identifikator organizacione jedinice", "Oznaka drzave", "Identifikator lijeka u poslovnici", Identifikator)
)
go

if exists(select 1 from sys.extended_properties p where
      p.major_id = object_id('"Stavka maloprodaje"')
  and p.minor_id = (select c.column_id from sys.columns c where c.object_id = p.major_id and c.name = 'Oznaka drzave')
)
begin
   declare @CurrentUser sysname
select @CurrentUser = user_name()
execute sp_dropextendedproperty 'MS_Description', 
   'schema', @CurrentUser, 'table', 'Stavka maloprodaje', 'column', 'Oznaka drzave'

end


select @CurrentUser = user_name()
execute sp_addextendedproperty 'MS_Description', 
   'https://www.nationsonline.org/oneworld/country_code_list.htm',
   'schema', @CurrentUser, 'table', 'Stavka maloprodaje', 'column', 'Oznaka drzave'
go

/*==============================================================*/
/* Index: "Lijek u prodaji u poslovnici_FK"                     */
/*==============================================================*/




create nonclustered index "Lijek u prodaji u poslovnici_FK" on "Stavka maloprodaje" ("Identifikator lijeka" ASC,
  "Identifikator poslovnog sistema" ASC,
  "Identifikator organizacione jedinice" ASC,
  "Oznaka drzave" ASC,
  "Identifikator lijeka u poslovnici" ASC)
go

/*==============================================================*/
/* Index: "Prodaja u poslovnici ima stavke_FK"                  */
/*==============================================================*/




create nonclustered index "Prodaja u poslovnici ima stavke_FK" on "Stavka maloprodaje" ("Identifikator prodaje" ASC)
go

/*==============================================================*/
/* Table: "Stavka nabavke iz centralnog skladista"              */
/*==============================================================*/
create table "Stavka nabavke iz centralnog skladista" (
   Identifikator        int                  identity,
   "Identifikator lijeka" int                  not null,
   "Identifikator nabavke" int                  not null,
   "Identifikator poslovnog sistema" bigint               not null,
   "Identifikator organizacione jedinice" numeric(4)           not null,
   "Identifikator lijeka u centralnom skladistu" int                  not null,
   "Oznaka drzave"      char(3)              not null,
   "Kolicina lijeka"    int                  not null,
   "Ukupan iznos bez PDV" float                not null,
   constraint "PK_STAVKA NABAVKE IZ CENTRALNO" primary key ("Identifikator nabavke", "Identifikator poslovnog sistema", "Identifikator organizacione jedinice", "Oznaka drzave", "Identifikator lijeka", "Identifikator lijeka u centralnom skladistu", Identifikator)
)
go

if exists(select 1 from sys.extended_properties p where
      p.major_id = object_id('"Stavka nabavke iz centralnog skladista"')
  and p.minor_id = (select c.column_id from sys.columns c where c.object_id = p.major_id and c.name = 'Oznaka drzave')
)
begin
   declare @CurrentUser sysname
select @CurrentUser = user_name()
execute sp_dropextendedproperty 'MS_Description', 
   'schema', @CurrentUser, 'table', 'Stavka nabavke iz centralnog skladista', 'column', 'Oznaka drzave'

end


select @CurrentUser = user_name()
execute sp_addextendedproperty 'MS_Description', 
   'https://www.nationsonline.org/oneworld/country_code_list.htm',
   'schema', @CurrentUser, 'table', 'Stavka nabavke iz centralnog skladista', 'column', 'Oznaka drzave'
go

/*==============================================================*/
/* Index: "Lijek u nabavci iz centralnog skladista_FK"          */
/*==============================================================*/




create nonclustered index "Lijek u nabavci iz centralnog skladista_FK" on "Stavka nabavke iz centralnog skladista" ("Identifikator poslovnog sistema" ASC,
  "Identifikator organizacione jedinice" ASC,
  "Oznaka drzave" ASC,
  "Identifikator lijeka" ASC,
  "Identifikator lijeka u centralnom skladistu" ASC)
go

/*=====================================================================*/
/* Index: "Nabavka u poslovnicu iz centralnog skladista ima stavke_FK" */
/*=====================================================================*/




create nonclustered index "Nabavka u poslovnicu iz centralnog skladista ima stavke_FK" on "Stavka nabavke iz centralnog skladista" ("Identifikator nabavke" ASC)
go

/*==============================================================*/
/* Table: "Stavka nabavke iz poslovnice"                        */
/*==============================================================*/
create table "Stavka nabavke iz poslovnice" (
   Identifikator        int                  identity,
   "Identifikator lijeka" int                  not null,
   "Identifikator nabavke" int                  not null,
   "Identifikator poslovnog sistema" bigint               not null,
   "Identifikator organizacione jedinice" numeric(4)           not null,
   "Identifikator lijeka u poslovnici" int                  not null,
   "Oznaka drzave"      char(3)              not null,
   "Kolicina lijeka"    int                  not null,
   "Ukupan iznos"       float                not null,
   constraint "PK_STAVKA NABAVKE IZ POSLOVNIC" primary key ("Identifikator nabavke", "Identifikator lijeka", "Identifikator poslovnog sistema", "Identifikator organizacione jedinice", "Oznaka drzave", "Identifikator lijeka u poslovnici", Identifikator)
)
go

if exists(select 1 from sys.extended_properties p where
      p.major_id = object_id('"Stavka nabavke iz poslovnice"')
  and p.minor_id = (select c.column_id from sys.columns c where c.object_id = p.major_id and c.name = 'Oznaka drzave')
)
begin
   declare @CurrentUser sysname
select @CurrentUser = user_name()
execute sp_dropextendedproperty 'MS_Description', 
   'schema', @CurrentUser, 'table', 'Stavka nabavke iz poslovnice', 'column', 'Oznaka drzave'

end


select @CurrentUser = user_name()
execute sp_addextendedproperty 'MS_Description', 
   'https://www.nationsonline.org/oneworld/country_code_list.htm',
   'schema', @CurrentUser, 'table', 'Stavka nabavke iz poslovnice', 'column', 'Oznaka drzave'
go

/*==============================================================*/
/* Index: "Lijek u nabavci iz poslovnice_FK"                    */
/*==============================================================*/




create nonclustered index "Lijek u nabavci iz poslovnice_FK" on "Stavka nabavke iz poslovnice" ("Identifikator lijeka" ASC,
  "Identifikator poslovnog sistema" ASC,
  "Identifikator organizacione jedinice" ASC,
  "Oznaka drzave" ASC,
  "Identifikator lijeka u poslovnici" ASC)
go

/*=================================================================*/
/* Index: "Nabavka u poslovnicu iz druge poslovnice ima stavke_FK" */
/*=================================================================*/




create nonclustered index "Nabavka u poslovnicu iz druge poslovnice ima stavke_FK" on "Stavka nabavke iz poslovnice" ("Identifikator nabavke" ASC)
go

/*==============================================================*/
/* Table: "Stavka nabavke od poslovnog saradnika"               */
/*==============================================================*/
create table "Stavka nabavke od poslovnog saradnika" (
   Identifikator        int                  identity,
   "Identifikator lijeka" int                  not null,
   "Identifikator nabavke lijeka" int                  not null,
   "Poslovni saradnik"  int                  not null,
   "Identifikator lijeka poslovnog saradnika" int                  not null,
   "Kolicina nabavljenog lijeka" int                  not null,
   "Ukupan iznos"       float                not null,
   constraint "PK_STAVKA NABAVKE OD POSLOVNOG" primary key ("Identifikator nabavke lijeka", "Poslovni saradnik", "Identifikator lijeka", "Identifikator lijeka poslovnog saradnika", Identifikator)
)
go

/*==============================================================*/
/* Index: "Lijek u nabavci od poslovnog saradnika_FK"           */
/*==============================================================*/




create nonclustered index "Lijek u nabavci od poslovnog saradnika_FK" on "Stavka nabavke od poslovnog saradnika" ("Poslovni saradnik" ASC,
  "Identifikator lijeka" ASC,
  "Identifikator lijeka poslovnog saradnika" ASC)
go

/*==================================================================*/
/* Index: "Nabavka u centralno skladiste od poslovnog saradnika_FK" */
/*==================================================================*/




create nonclustered index "Nabavka u centralno skladiste od poslovnog saradnika_FK" on "Stavka nabavke od poslovnog saradnika" ("Identifikator nabavke lijeka" ASC)
go

/*==============================================================*/
/* Table: "Stavka veleprodaje"                                  */
/*==============================================================*/
create table "Stavka veleprodaje" (
   Identifikator        int                  identity,
   "Identifikator lijeka" int                  not null,
   "Identifikator lijeka u centralnom skladistu" int                  not null,
   "Identifikator prodaje" int                  not null,
   "Identifikator poslovnog sistema" bigint               not null,
   "Identifikator organizacione jedinice" numeric(4)           not null,
   "Kolicina prodatog lijeka" int                  not null,
   "Ukupan  iznos"      float                not null,
   "Oznaka drzave"      char(3)              not null,
   constraint "PK_STAVKA VELEPRODAJE" primary key ("Identifikator poslovnog sistema", "Identifikator organizacione jedinice", "Oznaka drzave", "Identifikator lijeka", "Identifikator lijeka u centralnom skladistu", "Identifikator prodaje", Identifikator)
)
go

if exists(select 1 from sys.extended_properties p where
      p.major_id = object_id('"Stavka veleprodaje"')
  and p.minor_id = (select c.column_id from sys.columns c where c.object_id = p.major_id and c.name = 'Oznaka drzave')
)
begin
   declare @CurrentUser sysname
select @CurrentUser = user_name()
execute sp_dropextendedproperty 'MS_Description', 
   'schema', @CurrentUser, 'table', 'Stavka veleprodaje', 'column', 'Oznaka drzave'

end


select @CurrentUser = user_name()
execute sp_addextendedproperty 'MS_Description', 
   'https://www.nationsonline.org/oneworld/country_code_list.htm',
   'schema', @CurrentUser, 'table', 'Stavka veleprodaje', 'column', 'Oznaka drzave'
go

/*==============================================================*/
/* Index: "Lijek u prodaji iz centralnog skladista_FK"          */
/*==============================================================*/




create nonclustered index "Lijek u prodaji iz centralnog skladista_FK" on "Stavka veleprodaje" ("Identifikator poslovnog sistema" ASC,
  "Identifikator organizacione jedinice" ASC,
  "Oznaka drzave" ASC,
  "Identifikator lijeka" ASC,
  "Identifikator lijeka u centralnom skladistu" ASC)
go

/*==============================================================*/
/* Index: "Prodaja iz centralnog skladista ima stavke_FK"       */
/*==============================================================*/




create nonclustered index "Prodaja iz centralnog skladista ima stavke_FK" on "Stavka veleprodaje" ("Identifikator prodaje" ASC)
go

/*==============================================================*/
/* Table: "Struktura atributa"                                  */
/*==============================================================*/
create table "Struktura atributa" (
   Atr_Dr_Oznaka       char(3)              not null,
   Atr_Pos_Identifikator bigint               not null,
   Atr_Identifikator    bigint               not null,
   Dr_Oznaka           char(3)              not null,
   Pos_Identifikator    bigint               not null,
   Identifikator        bigint               not null,
   "Oznaka drzave"      char(3)              not null,
   "Poslovni sistem"    bigint               not null,
   Atribut              bigint               not null,
   "Sadrani atribut"   bigint               not null,
   constraint "PK_STRUKTURA ATRIBUTA" primary key (Atr_Dr_Oznaka, Atr_Pos_Identifikator, Atr_Identifikator, Dr_Oznaka, Pos_Identifikator, Identifikator, "Sadrani atribut", "Oznaka drzave", "Poslovni sistem", Atribut)
)
go

/*==============================================================*/
/* Index: "Sadrani atribut_FK"                                 */
/*==============================================================*/




create nonclustered index "Sadrani atribut_FK" on "Struktura atributa" ("Oznaka drzave" ASC,
  "Poslovni sistem" ASC,
  "Sadrani atribut" ASC)
go

/*==============================================================*/
/* Index: Atribut_FK                                            */
/*==============================================================*/




create nonclustered index Atribut_FK on "Struktura atributa" ("Oznaka drzave" ASC,
  "Poslovni sistem" ASC,
  Atribut ASC)
go

/*==============================================================*/
/* Table: Tabela                                                */
/*==============================================================*/
create table Tabela (
   "Oznaka drzave"      char(3)              not null,
   "Poslovni sistem"    bigint               not null,
   Identifikator        bigint               not null,
   Naziv                varchar(120)         not null,
   Kod                  varchar(30)          not null,
   constraint PK_TABELA primary key ("Oznaka drzave", "Poslovni sistem", Identifikator)
)
go

if exists(select 1 from sys.extended_properties p where
      p.major_id = object_id('Tabela')
  and p.minor_id = (select c.column_id from sys.columns c where c.object_id = p.major_id and c.name = 'Oznaka drzave')
)
begin
   declare @CurrentUser sysname
select @CurrentUser = user_name()
execute sp_dropextendedproperty 'MS_Description', 
   'schema', @CurrentUser, 'table', 'Tabela', 'column', 'Oznaka drzave'

end


select @CurrentUser = user_name()
execute sp_addextendedproperty 'MS_Description', 
   'https://www.nationsonline.org/oneworld/country_code_list.htm',
   'schema', @CurrentUser, 'table', 'Tabela', 'column', 'Oznaka drzave'
go

/*==============================================================*/
/* Index: "Resursi poslovnog sistema_FK"                        */
/*==============================================================*/




create nonclustered index "Resursi poslovnog sistema_FK" on Tabela ("Oznaka drzave" ASC,
  "Poslovni sistem" ASC)
go

/*==============================================================*/
/* Table: "Tip backupa"                                         */
/*==============================================================*/
create table "Tip backupa" (
   Identifikator        int                  not null,
   Naziv                varchar(200)         null,
   Opis                 varchar(200)         null,
   constraint "PK_TIP BACKUPA" primary key (Identifikator)
)
go

/*==============================================================*/
/* Table: "Tip dogadjaja"                                       */
/*==============================================================*/
create table "Tip dogadjaja" (
   Identifikator        int                  not null,
   Naziv                varchar(50)          not null,
   Opis                 varchar(200)         null,
   constraint "PK_TIP DOGADJAJA" primary key (Identifikator)
)
go

/*==============================================================*/
/* Table: "Tip izvještaja"                                      */
/*==============================================================*/
create table "Tip izvještaja" (
   Identifikator        int                  identity,
   Naziv                varchar(30)          not null,
   Opis                 varchar(100)         null,
   constraint "PK_TIP IZVJEŠTAJA" primary key (Identifikator)
)
go

/*==============================================================*/
/* Table: "Tip lijeka"                                          */
/*==============================================================*/
create table "Tip lijeka" (
   Identifikator        int                  not null,
   Naziv                varchar(50)          not null,
   Opis                 varchar(150)         null,
   constraint "PK_TIP LIJEKA" primary key (Identifikator)
)
go

/*==============================================================*/
/* Table: "Tip organizacione jedinice"                          */
/*==============================================================*/
create table "Tip organizacione jedinice" (
   Oznaka               char(1)              not null,
   Naziv                varchar(120)         not null,
   Opis                 varchar(256)         null,
   constraint "PK_TIP ORGANIZACIONE JEDINICE" primary key (Oznaka)
)
go

/*==============================================================*/
/* Table: "Tip poslovnog saradnika"                             */
/*==============================================================*/
create table "Tip poslovnog saradnika" (
   Identifikator        int                  not null,
   Naziv                varchar(50)          not null,
   Opis                 varchar(150)         null,
   constraint "PK_TIP POSLOVNOG SARADNIKA" primary key (Identifikator)
)
go

/*==============================================================*/
/* Table: "Tip poslovnog sistema"                               */
/*==============================================================*/
create table "Tip poslovnog sistema" (
   Oznaka               char(1)              not null,
   Naziv                varchar(120)         not null,
   Opis                 varchar(256)         null,
   constraint "PK_TIP POSLOVNOG SISTEMA" primary key (Oznaka)
)
go

/*==============================================================*/
/* Table: "Tip potrosnog materijalnog resursa"                  */
/*==============================================================*/
create table "Tip potrosnog materijalnog resursa" (
   Oznaka               char(5)              not null,
   Naziv                varchar(50)          not null,
   Opis                 varchar(100)         null,
   constraint "PK_TIP POTROSNOG MATERIJALNOG" primary key (Oznaka)
)
go

/*==============================================================*/
/* Table: "Tip regiona"                                         */
/*==============================================================*/
create table "Tip regiona" (
   Oznaka               char(1)              not null,
   Naziv                varchar(120)         not null,
   Opis                 varchar(265)         null,
   constraint "PK_TIP REGIONA" primary key (Oznaka)
)
go

/*==============================================================*/
/* Table: "Tip sloenog poslovnog sistema"                      */
/*==============================================================*/
create table "Tip sloenog poslovnog sistema" (
   Oznaka               char(1)              not null,
   Naziv                varchar(120)         not null,
   Opis                 varchar(256)         null,
   constraint "PK_TIP SLOENOG POSLOVNOG SIST" primary key (Oznaka)
)
go

/*==============================================================*/
/* Table: "Tip trajnog resursa"                                 */
/*==============================================================*/
create table "Tip trajnog resursa" (
   Identifikator        char(5)              not null,
   Naziv                varchar(50)          not null,
   Opis                 varchar(100)         null,
   constraint "PK_TIP TRAJNOG RESURSA" primary key (Identifikator)
)
go

/*==============================================================*/
/* Table: "Tip ugovora"                                         */
/*==============================================================*/
create table "Tip ugovora" (
   Identifikator        int                  not null,
   Naziv                varchar(50)          not null,
   Opis                 varchar(150)         null,
   constraint "PK_TIP UGOVORA" primary key (Identifikator)
)
go

/*==============================================================*/
/* Table: "Trajni materijalni resurs"                           */
/*==============================================================*/
create table "Trajni materijalni resurs" (
   Identifikator        char(5)              not null,
   "Identifikator tipa trajnog resursa" char(5)              not null,
   "Poslovni saradnik"  int                  not null,
   "Oznaka drzave"      char(3)              not null,
   "Poslovni sistem"    bigint               not null,
   "Rb evidencije odgovornog lica" int                  not null,
   "Identifikator ugovora" int                  not null,
   "Identifikator nabavke" int                  not null,
   Naziv                varchar(30)          not null,
   Opis                 varchar(150)         null,
   Kolicina             int                  null,
   constraint "PK_TRAJNI MATERIJALNI RESURS" primary key (Identifikator)
)
go

if exists(select 1 from sys.extended_properties p where
      p.major_id = object_id('"Trajni materijalni resurs"')
  and p.minor_id = (select c.column_id from sys.columns c where c.object_id = p.major_id and c.name = 'Oznaka drzave')
)
begin
   declare @CurrentUser sysname
select @CurrentUser = user_name()
execute sp_dropextendedproperty 'MS_Description', 
   'schema', @CurrentUser, 'table', 'Trajni materijalni resurs', 'column', 'Oznaka drzave'

end


select @CurrentUser = user_name()
execute sp_addextendedproperty 'MS_Description', 
   'https://www.nationsonline.org/oneworld/country_code_list.htm',
   'schema', @CurrentUser, 'table', 'Trajni materijalni resurs', 'column', 'Oznaka drzave'
go

/*==============================================================*/
/* Index: "Resurs dobijen nabavkom_FK"                          */
/*==============================================================*/




create nonclustered index "Resurs dobijen nabavkom_FK" on "Trajni materijalni resurs" ("Poslovni saradnik" ASC,
  "Oznaka drzave" ASC,
  "Poslovni sistem" ASC,
  "Rb evidencije odgovornog lica" ASC,
  "Identifikator ugovora" ASC,
  "Identifikator nabavke" ASC)
go

/*==============================================================*/
/* Index: "Resurs pridruen sistemu_FK"                         */
/*==============================================================*/




create nonclustered index "Resurs pridruen sistemu_FK" on "Trajni materijalni resurs" ("Oznaka drzave" ASC,
  "Poslovni sistem" ASC)
go

/*==============================================================*/
/* Index: "Tipizacija materijalnog resursa_FK"                  */
/*==============================================================*/




create nonclustered index "Tipizacija materijalnog resursa_FK" on "Trajni materijalni resurs" ("Identifikator tipa trajnog resursa" ASC)
go

/*==============================================================*/
/* Table: "Ucestalost backupa"                                  */
/*==============================================================*/
create table "Ucestalost backupa" (
   Identifikator        int                  not null,
   Naziv                varchar(200)         not null,
   "Broj dana"          int                  not null,
   constraint "PK_UCESTALOST BACKUPA" primary key (Identifikator)
)
go

/*==============================================================*/
/* Table: Ugovor                                                */
/*==============================================================*/
create table Ugovor (
   Identifikator        int                  identity,
   "Poslovni saradnik"  int                  not null,
   "Oznaka drzave"      char(3)              not null,
   "Poslovni sistem"    bigint               not null,
   "Odgovoran zaposleni" int                  not null,
   "Identifikator tipa ugovora" int                  not null,
   "Identifikator statusa ugovora" int                  not null,
   Od                   datetime             not null,
   Do                   datetime             not null,
   Naziv                varchar(50)          not null,
   Opis                 varchar(100)         null,
   constraint PK_UGOVOR primary key ("Poslovni saradnik", "Oznaka drzave", "Poslovni sistem", "Odgovoran zaposleni", Identifikator)
)
go

if exists(select 1 from sys.extended_properties p where
      p.major_id = object_id('Ugovor')
  and p.minor_id = (select c.column_id from sys.columns c where c.object_id = p.major_id and c.name = 'Oznaka drzave')
)
begin
   declare @CurrentUser sysname
select @CurrentUser = user_name()
execute sp_dropextendedproperty 'MS_Description', 
   'schema', @CurrentUser, 'table', 'Ugovor', 'column', 'Oznaka drzave'

end


select @CurrentUser = user_name()
execute sp_addextendedproperty 'MS_Description', 
   'https://www.nationsonline.org/oneworld/country_code_list.htm',
   'schema', @CurrentUser, 'table', 'Ugovor', 'column', 'Oznaka drzave'
go

/*==============================================================*/
/* Index: "Odgovoran za_FK"                                     */
/*==============================================================*/




create nonclustered index "Odgovoran za_FK" on Ugovor ("Oznaka drzave" ASC,
  "Poslovni sistem" ASC,
  "Odgovoran zaposleni" ASC)
go

/*==============================================================*/
/* Index: "Potpisuje ugovor_FK"                                 */
/*==============================================================*/




create nonclustered index "Potpisuje ugovor_FK" on Ugovor ("Poslovni saradnik" ASC)
go

/*==============================================================*/
/* Index: "Status ugovora_FK"                                   */
/*==============================================================*/




create nonclustered index "Status ugovora_FK" on Ugovor ("Identifikator statusa ugovora" ASC)
go

/*==============================================================*/
/* Index: "Tipizacija ugovora_FK"                               */
/*==============================================================*/




create nonclustered index "Tipizacija ugovora_FK" on Ugovor ("Identifikator tipa ugovora" ASC)
go

/*==============================================================*/
/* Table: "Vrsta radnog odnosa"                                 */
/*==============================================================*/
create table "Vrsta radnog odnosa" (
   Oznaka               char(2)              not null,
   Naziv                varchar(120)         not null,
   Opis                 varchar(256)         null,
   constraint "PK_VRSTA RADNOG ODNOSA" primary key (Oznaka)
)
go

/*==============================================================*/
/* Table: "Školska sprema"                                      */
/*==============================================================*/
create table "Školska sprema" (
   Oznaka               char(2)              not null,
   Stepen               numeric(1)           not null,
   "Nivo obrazovanja"   smallint             not null,
   Naziv                varchar(120)         not null,
   Opis                 varchar(256)         null,
   constraint "PK_ŠKOLSKA SPREMA" primary key (Stepen, "Nivo obrazovanja", Oznaka)
)
go

/*==============================================================*/
/* Index: "Koje školske spreme_FK"                              */
/*==============================================================*/




create nonclustered index "Koje školske spreme_FK" on "Školska sprema" (Stepen ASC,
  "Nivo obrazovanja" ASC)
go

alter table "Adresni podaci"
   add constraint "FK_ADRESNI _KOD DRUGO_POSLOVNI" foreign key ("Drava poslodavca", Poslodavac)
      references "Poslovni sistem" ("Oznaka drzave", Identifikator)
go

alter table "Adresni podaci"
   add constraint "FK_ADRESNI _KONTAKT P_REGISTAR" foreign key ("Reg_Oznaka drzave", Identifikator, Zaposleni)
      references "Registar zaposlenih" ("Oznaka drzave", "Poslovni sistem", "Redni broj evidencije")
go

alter table "Adresni podaci"
   add constraint "FK_ADRESNI _MJESTO AD_NASELJEN" foreign key ("Oznaka drzave", Mjesto)
      references "Naseljeno mjesto" ("Oznaka drzave", Oznaka)
go

alter table Atribut
   add constraint "FK_ATRIBUT_RESURSI P_POSLOVNI" foreign key ("Oznaka drzave", "Poslovni sistem")
      references "Poslovni sistem" ("Oznaka drzave", Identifikator)
go

alter table "Backup datoteka"
   add constraint "FK_BACKUP D_FAJLOVI G_BACKUP Z" foreign key ("Identifikator backup zadatka")
      references "Backup zadatak" (Identifikator)
go

alter table "Backup datoteka"
   add constraint "FK_BACKUP D_LOKACIJA _LOKACIJA" foreign key ("Identifikator lokacije")
      references Lokacija (Identifikator)
go

alter table "Backup zadatak"
   add constraint "FK_BACKUP Z_STANJE BA_STATUS B" foreign key ("Identifikator statusa backupa")
      references "Status backupa" (Identifikator)
go

alter table "Backup zadatak"
   add constraint "FK_BACKUP Z_TIPIZACIJ_TIP BACK" foreign key ("Identifikator tipa backupa")
      references "Tip backupa" (Identifikator)
go

alter table "Backup zadatak"
   add constraint "FK_BACKUP Z_ZADACI U _RASPORED" foreign key ("Identifikator rasporeda backupa")
      references "Raspored backupa" (Identifikator)
go

alter table Drava
   add constraint "FK_DRAVA_AKTUELNI _NASELJEN" foreign key (Oznaka, "Glavni grad")
      references "Naseljeno mjesto" ("Oznaka drzave", Oznaka)
go

alter table Drava
   add constraint "FK_DRAVA_TEKUCE UR_DRAVNO" foreign key ("Dravno uredenje")
      references "Dravno uredenje" (Oznaka)
go

alter table Dravljanstvo
   add constraint FK_DRAVLJA_DRAVLJAN_REGISTAR foreign key ("Oznaka drzave", Identifikator, Zaposleni)
      references "Registar zaposlenih" ("Oznaka drzave", "Poslovni sistem", "Redni broj evidencije")
go

alter table Dravljanstvo
   add constraint FK_DRAVLJA_DRAVLJAN_DRAVA foreign key (Dravljanstvo)
      references Drava (Oznaka)
go

alter table "Evidencija dogadjaja"
   add constraint "FK_EVIDENCI_IZVRŠENA _KORISNIC" foreign key ("Oznaka drzave", "Identifikator poslovnog sistema", "User ID")
      references "Korisnicki nalog" ("Oznaka drzave", "Poslovni sistem", "User ID")
go

alter table "Evidencija dogadjaja"
   add constraint "FK_EVIDENCI_TIPIZACIJ_TIP DOGA" foreign key ("Identifikator tipa dogadjaja")
      references "Tip dogadjaja" (Identifikator)
go

alter table "Evidencija gresaka"
   add constraint FK_EVIDENCI_PRIJAVLJE_KORISNIC foreign key ("Oznaka drzave", "Identifikator poslovnog sistema", "User ID")
      references "Korisnicki nalog" ("Oznaka drzave", "Poslovni sistem", "User ID")
go

alter table "Evidencija pristupa"
   add constraint "FK_EVIDENCI_KORISNIK _KORISNIC" foreign key ("Oznaka drzave", "Identifikator poslovnog sistema", "User ID")
      references "Korisnicki nalog" ("Oznaka drzave", "Poslovni sistem", "User ID")
go

alter table "Glavni grad"
   add constraint "FK_GLAVNI G_GLAVNI GR_DRAVA" foreign key ("Oznaka drzave")
      references Drava (Oznaka)
go

alter table "Glavni grad"
   add constraint "FK_GLAVNI G_GLAVNI GR_NASELJEN" foreign key ("Oznaka drzave", "Glavni grad")
      references "Naseljeno mjesto" ("Oznaka drzave", Oznaka)
go

alter table "Istorija uredenja"
   add constraint "FK_ISTORIJA_KROZ ISTO_DRAVA" foreign key (Drava)
      references Drava (Oznaka)
go

alter table "Istorija uredenja"
   add constraint "FK_ISTORIJA_UREĞENJE _DRAVNO" foreign key ("Dravno uredenje")
      references "Dravno uredenje" (Oznaka)
go

alter table "Izabrani tipovi organizacione jedinice"
   add constraint "FK_IZABRANI_IZABRANA _TIP ORGA" foreign key ("Tip organizacione jedinice")
      references "Tip organizacione jedinice" (Oznaka)
go

alter table "Izabrani tipovi organizacione jedinice"
   add constraint "FK_IZABRANI_IZBOR TIP_POSLOVNI" foreign key ("Oznaka drzave", "Poslovni sistem")
      references "Poslovni sistem" ("Oznaka drzave", Identifikator)
go

alter table Izvještaj
   add constraint "FK_IZVJEŠTA_KREIRA IZ_REGISTAR" foreign key ("Oznaka drzave", "Poslovni sistem", "Rb evidencije kreatora izvjestaja")
      references "Registar zaposlenih" ("Oznaka drzave", "Poslovni sistem", "Redni broj evidencije")
go

alter table Izvještaj
   add constraint "FK_IZVJEŠTA_TIPIZACIJ_TIP IZVJ" foreign key ("Identifikator tipa izvjestaja")
      references "Tip izvještaja" (Identifikator)
go

alter table "Izvoz izvještaja"
   add constraint "FK_IZVOZ IZ_EKSPORTOV_IZVJEŠTA" foreign key ("Identifikator izvjestaja")
      references Izvještaj (Identifikator)
go

alter table "Katalog radnih mjesta"
   add constraint "FK_KATALOG _IMA RADNA_POSLOVNI" foreign key ("Oznaka drzave", "Poslovni sistem")
      references "Poslovni sistem" ("Oznaka drzave", Identifikator)
go

alter table "Katalog zanimanja"
   add constraint "FK_KATALOG _REGISTROV_DRAVA" foreign key (Drava)
      references Drava (Oznaka)
go

alter table "Katalog zvanja"
   add constraint "FK_KATALOG _KATALOG Z_DRAVA" foreign key (Dr_Oznaka)
      references Drava (Oznaka)
go

alter table "Korisnicki nalog"
   add constraint "FK_KORISNIC_NALOG ZAP_REGISTAR" foreign key ("Oznaka drzave", "Poslovni sistem", Zaposleni)
      references "Registar zaposlenih" ("Oznaka drzave", "Poslovni sistem", "Redni broj evidencije")
go

alter table "Korisnicki nalog"
   add constraint FK_KORISNIC_REGISTROV_POSLOVNI foreign key ("Oznaka drzave", "Poslovni sistem")
      references "Poslovni sistem" ("Oznaka drzave", Identifikator)
go

alter table Lijek
   add constraint "FK_LIJEK_OBLIK LIJ_OBLIK LI" foreign key ("Identifikator oblika lijeka")
      references "Oblik lijeka" (Identifikator)
go

alter table Lijek
   add constraint "FK_LIJEK_TIPIZACIJ_TIP LIJE" foreign key ("Identifikator tipa lijeka")
      references "Tip lijeka" (Identifikator)
go

alter table "Lijek na receptu"
   add constraint "FK_LIJEK NA_LIJEK IMA_LIJEK" foreign key ("Identifikator lijeka")
      references Lijek (Identifikator)
go

alter table "Lijek na receptu"
   add constraint "FK_LIJEK NA_RECEPT ZA_RECEPT" foreign key ("Identifikator recepta")
      references Recept (Identifikator)
go

alter table "Lijek poslovnog saradnika"
   add constraint "FK_LIJEK PO_LIJEK PRI_LIJEK" foreign key ("Identifikator lijeka")
      references Lijek (Identifikator)
go

alter table "Lijek poslovnog saradnika"
   add constraint "FK_LIJEK PO_POSLOVNI _POSLOVNI" foreign key ("Poslovni saradnik")
      references "Poslovni saradnik" (Identifikator)
go

alter table "Lijek u centralnom skladištu"
   add constraint "FK_LIJEK U _CENTRALNO_ORGANIZA" foreign key ("Identifikator poslovnog sistema", "Identifikator organizacione jedinice", "Oznaka drzave")
      references "Organizaciona jedinica" ("Identifikator poslovnog sistema", Oznaka, "Oznaka drzave")
go

alter table "Lijek u centralnom skladištu"
   add constraint "FK_LIJEK U _LIJEK PRI_LIJEK2" foreign key ("Identifikator lijeka")
      references Lijek (Identifikator)
go

alter table "Lijek u poslovnici"
   add constraint "FK_LIJEK U _LIJEK PRI_LIJEK" foreign key ("Identifikator lijeka")
      references Lijek (Identifikator)
go

alter table "Lijek u poslovnici"
   add constraint "FK_LIJEK U _POSLOVNIC_ORGANIZA" foreign key ("Identifikator poslovnog sistema", "Identifikator organizacione jedinice", "Oznaka drzave")
      references "Organizaciona jedinica" ("Identifikator poslovnog sistema", Oznaka, "Oznaka drzave")
go

alter table "Lista zvanja"
   add constraint "FK_LISTA ZV_LISTA ZVA_KATALOG" foreign key (Dr_Oznaka, Zvanje)
      references "Katalog zvanja" (Dr_Oznaka, Oznaka)
go

alter table "Lista zvanja"
   add constraint "FK_LISTA ZV_OBUHVATA _ŠKOLSKA" foreign key (Stepen, "Nivo obrazovanja", "Školska sprema")
      references "Školska sprema" (Stepen, "Nivo obrazovanja", Oznaka)
go

alter table "Mjesna zajednica"
   add constraint "FK_MJESNA Z_IMA MJESN_OPŠTINA" foreign key (Dr_Oznaka, "Oznaka opštine")
      references Opština ("Oznaka drzave", "Oznaka opštine")
go

alter table "Mjesna zajednica"
   add constraint "FK_MJESNA Z_SJEDIŠTE _NASELJEN" foreign key (Dr_Oznaka, "Mjesna kancelarija")
      references "Naseljeno mjesto" ("Oznaka drzave", Oznaka)
go

alter table "Mjesno pokrivanje naselja"
   add constraint "FK_MJESNO P_MJESNA ZA_MJESNA Z" foreign key ("Oznaka opštine", "Mjesna zajednica")
      references "Mjesna zajednica" ("Oznaka opštine", Identifikator)
go

alter table "Mjesno pokrivanje naselja"
   add constraint "FK_MJESNO P_PRIPADA M_NASELJEN" foreign key ("Oznaka drzave", "Naseljeno mjesto")
      references "Naseljeno mjesto" ("Oznaka drzave", Oznaka)
go

alter table Nabavka
   add constraint "FK_NABAVKA_NARUDBA _UGOVOR" foreign key ("Poslovni saradnik", "Oznaka drzave", "Poslovni sistem", "Rb evidencije odgovornog lica", "Identifikator ugovora")
      references Ugovor ("Poslovni saradnik", "Oznaka drzave", "Poslovni sistem", "Odgovoran zaposleni", Identifikator)
go

alter table Nabavka
   add constraint FK_NABAVKA_NARUCILAC_REGISTAR foreign key ("Oznaka drzave", "Poslovni sistem", "Rb evidencije narucioca")
      references "Registar zaposlenih" ("Oznaka drzave", "Poslovni sistem", "Redni broj evidencije")
go

alter table Nabavka
   add constraint FK_NABAVKA_PREUZIMAL_REGISTAR foreign key ("Oznaka drzave", "Poslovni sistem", "Rb evidencije preuzimaoca")
      references "Registar zaposlenih" ("Oznaka drzave", "Poslovni sistem", "Redni broj evidencije")
go

alter table Nabavka
   add constraint "FK_NABAVKA_IMA STATU_STATUS N" foreign key ("Status nabavke")
      references "Status nabavke" (Identifikator)
go

alter table "Nabavka lijeka"
   add constraint "FK_NABAVKA _NABAVKA Z_ORGANIZA" foreign key ("Identifikator poslovnog sistema", "Identifikator organizacione jedinice", "Oznaka drzave")
      references "Organizaciona jedinica" ("Identifikator poslovnog sistema", Oznaka, "Oznaka drzave")
go

alter table "Nabavka lijeka"
   add constraint "FK_NABAVKA _STATUS NA_STATUS N" foreign key ("Identifikator statusa nabavke")
      references "Status nabavke lijeka" (Identifikator)
go

alter table "Nabavka lijeka"
   add constraint "FK_NABAVKA _ZAPOSLENI_REGISTAR" foreign key ("Oznaka drzave", "Identifikator poslovnog sistema", "Rb evidencije odgovornog lica")
      references "Registar zaposlenih" ("Oznaka drzave", "Poslovni sistem", "Redni broj evidencije")
go

alter table Nadleznost
   add constraint FK_NADLEZNO_NADLEZNOS_SISTEMAT foreign key ("Identifikator sistematizacije")
      references Sistematizacija (Identifikator)
go

alter table Nadleznost
   add constraint "FK_NADLEZNO_JE NADRED_KATALOG" foreign key ("Oznaka drzave", "Identifikator poslovnog sistema", "Oznaka nadredjenog")
      references "Katalog radnih mjesta" ("Oznaka drzave", "Poslovni sistem", Oznaka)
go

alter table Nadleznost
   add constraint "FK_NADLEZNO_JE PODRED_KATALOG" foreign key ("Oznaka drzave", "Identifikator poslovnog sistema", "Oznaka podredjenog")
      references "Katalog radnih mjesta" ("Oznaka drzave", "Poslovni sistem", Oznaka)
go

alter table "Naseljeno mjesto"
   add constraint "FK_NASELJEN_SADRI NA_DRAVA" foreign key ("Oznaka drzave")
      references Drava (Oznaka)
go

alter table "Obrazuju za"
   add constraint "FK_OBRAZUJU_OBRAZUJU _POSLOVNI" foreign key ("Oznaka drzave", "Poslovni sistem")
      references "Poslovni sistem" ("Oznaka drzave", Identifikator)
go

alter table "Obrazuju za"
   add constraint "FK_OBRAZUJU_ŠKOLSKE S_ŠKOLSKA" foreign key (Stepen, "Nivo obrazovanja", "Školska sprema")
      references "Školska sprema" (Stepen, "Nivo obrazovanja", Oznaka)
go

alter table "Obuhvata naselja"
   add constraint "FK_OBUHVATA_OBUHVATA _REGION" foreign key (Oznaka, "Oznaka regiona")
      references Region ("Tip regiona", "Oznaka regiona")
go

alter table "Obuhvata naselja"
   add constraint "FK_OBUHVATA_PRIPADA R_NASELJEN" foreign key ("Oznaka drzave", "Naseljeno mjesto")
      references "Naseljeno mjesto" ("Oznaka drzave", Oznaka)
go

alter table "Obuhvata opštine"
   add constraint "FK_OBUHVATA_OPŠTINA O_OPŠTINA" foreign key ("Oznaka drzave", "Oznaka opštine")
      references Opština ("Oznaka drzave", "Oznaka opštine")
go

alter table "Obuhvata opštine"
   add constraint "FK_OBUHVATA_OBUHVATA _NASELJEN2" foreign key ("Oznaka drzave", "Naseljeno mjesto")
      references "Naseljeno mjesto" ("Oznaka drzave", Oznaka)
go

alter table Opština
   add constraint "FK_OPŠTINA_LOKALNA S_DRAVA" foreign key ("Oznaka drzave")
      references Drava (Oznaka)
go

alter table Opština
   add constraint "FK_OPŠTINA_SJEDIŠTE _NASELJEN" foreign key ("Oznaka drzave", "Sjedište opštine")
      references "Naseljeno mjesto" ("Oznaka drzave", Oznaka)
go

alter table "Organizacija potrosnih resursa"
   add constraint FK_ORGANIZA_ORGANIZAC_ORGANIZA foreign key ("Identifikator poslovnog sistema", "Oznaka organizacione jedinice", "Oznaka drzave")
      references "Organizaciona jedinica" ("Identifikator poslovnog sistema", Oznaka, "Oznaka drzave")
go

alter table "Organizacija potrosnih resursa"
   add constraint "FK_ORGANIZA_RESURS PR_POTROŠNI" foreign key ("Identifikator potrosnog resursa")
      references "Potrošni materijalni resurs" (Sifra)
go

alter table "Organizacija trajnih resursa"
   add constraint FK_ORGANIZA_ORGANIZAC_ORGANIZA2 foreign key ("Identifikator poslovnog sistema", "Oznaka organizacione jedinice", "Oznaka drzave")
      references "Organizaciona jedinica" ("Identifikator poslovnog sistema", Oznaka, "Oznaka drzave")
go

alter table "Organizacija trajnih resursa"
   add constraint "FK_ORGANIZA_RESURS PR_TRAJNI M" foreign key ("Identifikator trajnog resursa")
      references "Trajni materijalni resurs" (Identifikator)
go

alter table "Organizaciona jedinica"
   add constraint "FK_ORGANIZA_SJEDIŠTE _NASELJEN" foreign key ("Oznaka drzave", "Sjedište organizacione jedinice")
      references "Naseljeno mjesto" ("Oznaka drzave", Oznaka)
go

alter table "Organizaciona jedinica"
   add constraint FK_ORGANIZA_TIPIZACIJ_IZABRANI foreign key ("Tip organizacione jedinice", "Oznaka drzave", "Identifikator poslovnog sistema")
      references "Izabrani tipovi organizacione jedinice" ("Tip organizacione jedinice", "Oznaka drzave", "Poslovni sistem")
go

alter table "Organizaciona jedinica"
   add constraint FK_ORGANIZA_UNUTRAŠNJ_POSLOVNI foreign key ("Oznaka drzave", "Identifikator poslovnog sistema")
      references "Poslovni sistem" ("Oznaka drzave", Identifikator)
go

alter table "Personalna restrikcija"
   add constraint FK_PERSONAL_PERSONALN_PRIPADA foreign key ("Oznaka drzave", "Poslovni sistem", Korisnik, Rola, Identifikator)
      references "Pripada roli" ("Oznaka drzave", "Poslovni sistem", Korisnik, "Oznaka role", Identifikator)
go

alter table "Personalna restrikcija"
   add constraint FK_PERSONAL_PERSONALN_ATRIBUT foreign key ("Oznaka drzave", "Poslovni sistem", Atribut)
      references Atribut ("Oznaka drzave", "Poslovni sistem", Identifikator)
go

alter table "Personalna restrikcija"
   add constraint FK_PERSONAL_PERSONALN_TABELA foreign key ("Oznaka drzave", "Poslovni sistem", Tabela)
      references Tabela ("Oznaka drzave", "Poslovni sistem", Identifikator)
go

alter table "Podaci o obrazovanju"
   add constraint "FK_PODACI O_OBRAZOVNA_POSLOVNI" foreign key ("Oznaka drzave", "Obrazovna ustanova")
      references "Poslovni sistem" ("Oznaka drzave", Identifikator)
go

alter table "Podaci o obrazovanju"
   add constraint "FK_PODACI O_PODACI O _REGISTAR" foreign key (Kat_Dr_Oznaka, "Poslovni sistem", Zaposleni)
      references "Registar zaposlenih" ("Oznaka drzave", "Poslovni sistem", "Redni broj evidencije")
go

alter table "Podaci o obrazovanju"
   add constraint "FK_PODACI O_TIPIZACIJ_KATALOG" foreign key (Kat_Dr_Oznaka, Zvanje)
      references "Katalog zvanja" (Dr_Oznaka, Oznaka)
go

alter table "Podaci o obrazovanju"
   add constraint "FK_PODACI O_TIPIZACIJ_ŠKOLSKA" foreign key (Stepen, "Nivo obrazovanja", "Školska sprema")
      references "Školska sprema" (Stepen, "Nivo obrazovanja", Oznaka)
go

alter table "Poslovni saradnik"
   add constraint "FK_POSLOVNI_TIPIZACIJ_TIP POSL2" foreign key ("Identifikator tipa saradnika")
      references "Tip poslovnog saradnika" (Identifikator)
go

alter table "Poslovni sistem"
   add constraint "FK_POSLOVNI_DRAVA PO_DRAVA" foreign key ("Oznaka drzave")
      references Drava (Oznaka)
go

alter table "Poslovni sistem"
   add constraint "FK_POSLOVNI_PRAVNI SL_POSLOVNI" foreign key ("Oznaka drzave pravnog sljedbenika", "Poslovni sistem sljedbenik")
      references "Poslovni sistem" ("Oznaka drzave", Identifikator)
go

alter table "Poslovni sistem"
   add constraint "FK_POSLOVNI_SJEDIŠTE _NASELJEN" foreign key ("Oznaka drzave", "Sjedište poslovnog sistema")
      references "Naseljeno mjesto" ("Oznaka drzave", Oznaka)
go

alter table "Poslovni sistem"
   add constraint "FK_POSLOVNI_TIPIZACIJ_TIP POSL" foreign key ("Tip poslovnog sistema")
      references "Tip poslovnog sistema" (Oznaka)
go

alter table "Potrebna školska sprema"
   add constraint "FK_POTREBNA_POTREBNA _ŠKOLSKA" foreign key (Stepen, "Nivo obrazovanja", "Školska sprema")
      references "Školska sprema" (Stepen, "Nivo obrazovanja", Oznaka)
go

alter table "Potrebna školska sprema"
   add constraint "FK_POTREBNA_ŠKOLSKA S_KATALOG" foreign key ("Oznaka drzave", "Poslovni sistem", "Radno mjesto")
      references "Katalog radnih mjesta" ("Oznaka drzave", "Poslovni sistem", Oznaka)
go

alter table "Potrebne spreme"
   add constraint "FK_POTREBNE_POTREBNE _ŠKOLSKA" foreign key (Stepen, "Nivo obrazovanja", "Školska sprema")
      references "Školska sprema" (Stepen, "Nivo obrazovanja", Oznaka)
go

alter table "Potrebne spreme"
   add constraint "FK_POTREBNE_POTREBNE _KATALOG" foreign key (Drava, Zanimanje)
      references "Katalog zanimanja" (Drava, Zanimanje)
go

alter table "Potrosnja resursa"
   add constraint FK_POTROSNJ_POTROSNJA_POTROŠNI foreign key (Sifra)
      references "Potrošni materijalni resurs" (Sifra)
go

alter table "Potrošni materijalni resurs"
   add constraint FK_POTROŠNI_NABAVLJEN_NABAVKA foreign key ("Poslovni saradnik", "Oznaka drzave", "Poslovni sistem", "Rb evidencije odgovornog lica", "Identifikator ugovora", "Identifikator nabavke")
      references Nabavka ("Poslovni saradnik", "Oznaka drzave", "Poslovni sistem", "Rb evidencije odgovornog lica", "Identifikator ugovora", Identifikator)
go

alter table "Potrošni materijalni resurs"
   add constraint "FK_POTROŠNI_RESURS PR_POSLOVNI" foreign key ("Oznaka drzave", "Poslovni sistem")
      references "Poslovni sistem" ("Oznaka drzave", Identifikator)
go

alter table "Potrošni materijalni resurs"
   add constraint "FK_POTROŠNI_TIPIZACIJ_TIP POTR" foreign key ("Identifikator tipa potrosnog resursa")
      references "Tip potrosnog materijalnog resursa" (Oznaka)
go

alter table "Povezana sa"
   add constraint "FK_POVEZANA_POVEZANA _TABELA" foreign key ("Oznaka drzave", "Poslovni sistem", "Povezana tabela")
      references Tabela ("Oznaka drzave", "Poslovni sistem", Identifikator)
go

alter table "Povezana sa"
   add constraint FK_POVEZANA_TABELA_TABELA foreign key ("Oznaka drzave", "Poslovni sistem", Tabela)
      references Tabela ("Oznaka drzave", "Poslovni sistem", Identifikator)
go

alter table "Pravni nasljednik"
   add constraint "FK_PRAVNI N_DRAVA PR_DRAVA" foreign key (Nasljednica)
      references Drava (Oznaka)
go

alter table "Pravni nasljednik"
   add constraint "FK_PRAVNI N_NASLJEĞEN_DRAVA" foreign key (Nasljedena)
      references Drava (Oznaka)
go

alter table "Pravo na podsistem"
   add constraint "FK_PRAVO NA_ROLA OBUH_ROLA" foreign key ("Oznaka drzave", "Poslovni sistem", Rola)
      references Rola ("Oznaka drzave", "Poslovni sistem", "Oznaka role")
go

alter table "Pravo na podsistem"
   add constraint "FK_PRAVO NA_SISTEM PR_SISTEM I" foreign key ("Oznaka drzave", "Poslovni sistem", Sistem)
      references "Sistem ili podsistem" ("Oznaka drzave", "Poslovni sistem", Identifikator)
go

alter table "Predefinisane role radnih mjesta"
   add constraint FK_PREDEFIN_PREDEFINI_KATALOG foreign key ("Oznaka drzave", "Poslovni sistem", "Radno mjesto")
      references "Katalog radnih mjesta" ("Oznaka drzave", "Poslovni sistem", Oznaka)
go

alter table "Predefinisane role radnih mjesta"
   add constraint "FK_PREDEFIN_ROLE ZA R_ROLA" foreign key ("Oznaka drzave", "Poslovni sistem", "Oznaka role")
      references Rola ("Oznaka drzave", "Poslovni sistem", "Oznaka role")
go

alter table "Pripada roli"
   add constraint "FK_PRIPADA _KO JE U G_ROLA" foreign key ("Oznaka drzave", "Poslovni sistem", "Oznaka role")
      references Rola ("Oznaka drzave", "Poslovni sistem", "Oznaka role")
go

alter table "Pripada roli"
   add constraint "FK_PRIPADA _SVRSTAN U_KORISNIC" foreign key ("Oznaka drzave", "Poslovni sistem", Korisnik)
      references "Korisnicki nalog" ("Oznaka drzave", "Poslovni sistem", "User ID")
go

alter table Prodaja
   add constraint "FK_PRODAJA_IZVRSENA _METODA P" foreign key ("Identifikator metode placanja")
      references "Metoda placanja" (Identifikator)
go

alter table Prodaja
   add constraint "FK_PRODAJA_PRODAJA P_POSLOVNI" foreign key ("Poslovni saradnik")
      references "Poslovni saradnik" (Identifikator)
go

alter table Prodaja
   add constraint FK_PRODAJA_ZAPOSLENI_REGISTAR foreign key ("Oznaka drzave", "Poslovni sistem", "Rb evidencije prodavca")
      references "Registar zaposlenih" ("Oznaka drzave", "Poslovni sistem", "Redni broj evidencije")
go

alter table "Radna mjesta u organizacionoj jedinici"
   add constraint "FK_RADNA MJ_ORGANIZAC_ORGANIZA" foreign key ("Identifikator poslovnog sistema", "Identifikator organizacione jedinice", "Oznaka drzave")
      references "Organizaciona jedinica" ("Identifikator poslovnog sistema", Oznaka, "Oznaka drzave")
go

alter table "Radna mjesta u organizacionoj jedinici"
   add constraint "FK_RADNA MJ_RADNO MJE_KATALOG" foreign key ("Oznaka drzave", "Identifikator poslovnog sistema", "Identifikator kataloga")
      references "Katalog radnih mjesta" ("Oznaka drzave", "Poslovni sistem", Oznaka)
go

alter table "Raspored backupa"
   add constraint FK_RASPORED_UCESTALOS_UCESTALO foreign key ("Identifikator ucestalosti backupa")
      references "Ucestalost backupa" (Identifikator)
go

alter table "Raspored na radna mjesta"
   add constraint "FK_RASPORED_KADROVI U_ORGANIZA" foreign key ("Poslovni sistem", "Organizaciona jedinica", "Oznaka drzave")
      references "Organizaciona jedinica" ("Identifikator poslovnog sistema", Oznaka, "Oznaka drzave")
go

alter table "Raspored na radna mjesta"
   add constraint "FK_RASPORED_RASPORED _KATALOG" foreign key ("Oznaka drzave", "Poslovni sistem", "Radno mjesto")
      references "Katalog radnih mjesta" ("Oznaka drzave", "Poslovni sistem", Oznaka)
go

alter table "Raspored na radna mjesta"
   add constraint "FK_RASPORED_RASPORED _REGISTAR" foreign key ("Oznaka drzave", "Poslovni sistem", Zaposleni)
      references "Registar zaposlenih" ("Oznaka drzave", "Poslovni sistem", "Redni broj evidencije")
go

alter table "Raspored na radna mjesta"
   add constraint "FK_RASPORED_TIPIZACIJ_VRSTA RA" foreign key ("Vrsta radnog odnosa")
      references "Vrsta radnog odnosa" (Oznaka)
go

alter table Region
   add constraint FK_REGION_ADMINISTR_NASELJEN foreign key ("Oznaka drzave", "Administrativno sjedište")
      references "Naseljeno mjesto" ("Oznaka drzave", Oznaka)
go

alter table Region
   add constraint "FK_REGION_MATICNA D_DRAVA" foreign key ("Pripada dravi")
      references Drava (Oznaka)
go

alter table Region
   add constraint "FK_REGION_TIPIZACIJ_TIP REGI" foreign key ("Tip regiona")
      references "Tip regiona" (Oznaka)
go

alter table "Registar zaposlenih"
   add constraint FK_REGISTAR_ZAPOŠLJAV_POSLOVNI foreign key ("Oznaka drzave", "Poslovni sistem")
      references "Poslovni sistem" ("Oznaka drzave", Identifikator)
go

alter table "Restrikcija atributa"
   add constraint "FK_RESTRIKC_ATRIBUTI _ATRIBUT" foreign key ("Oznaka drzave", Atribut, "Poslovni sistem")
      references Atribut ("Oznaka drzave", "Poslovni sistem", Identifikator)
go

alter table "Restrikcija atributa"
   add constraint "FK_RESTRIKC_ROLA OBUH_ROLA2" foreign key ("Oznaka drzave", Atribut, Rola)
      references Rola ("Oznaka drzave", "Poslovni sistem", "Oznaka role")
go

alter table "Restrikcija nad tabelama"
   add constraint "FK_RESTRIKC_ROLA OBUH_ROLA" foreign key ("Oznaka drzave", "Poslovni sistem", Rola)
      references Rola ("Oznaka drzave", "Poslovni sistem", "Oznaka role")
go

alter table "Restrikcija nad tabelama"
   add constraint "FK_RESTRIKC_TABELE PR_TABELA" foreign key ("Oznaka drzave", "Poslovni sistem", Tabela)
      references Tabela ("Oznaka drzave", "Poslovni sistem", Identifikator)
go

alter table Rola
   add constraint "FK_ROLA_ROLE POSL_POSLOVNI" foreign key ("Oznaka drzave", "Poslovni sistem")
      references "Poslovni sistem" ("Oznaka drzave", Identifikator)
go

alter table "Sadri atribute"
   add constraint "FK_SADRI A_PRIPADAJU_ATRIBUT" foreign key ("Oznaka drzave", "Poslovni sistem", Atribut)
      references Atribut ("Oznaka drzave", "Poslovni sistem", Identifikator)
go

alter table "Sadri atribute"
   add constraint "FK_SADRI A_SADRI AT_TABELA" foreign key ("Oznaka drzave", "Poslovni sistem", Tabela)
      references Tabela ("Oznaka drzave", "Poslovni sistem", Identifikator)
go

alter table "Sadri podsisteme"
   add constraint "FK_SADRI P_PODSISTEM_SISTEM I" foreign key ("Oznaka drzave", "Poslovni sistem", Podsistem)
      references "Sistem ili podsistem" ("Oznaka drzave", "Poslovni sistem", Identifikator)
go

alter table "Sadri podsisteme"
   add constraint "FK_SADRI P_SISTEM_SISTEM I" foreign key ("Oznaka drzave", "Poslovni sistem", Sistem)
      references "Sistem ili podsistem" ("Oznaka drzave", "Poslovni sistem", Identifikator)
go

alter table "Sadri tabele"
   add constraint "FK_SADRI T_PRIPADAJU_TABELA" foreign key ("Oznaka drzave", "Poslovni sistem", Tabela)
      references Tabela ("Oznaka drzave", "Poslovni sistem", Identifikator)
go

alter table "Sadri tabele"
   add constraint "FK_SADRI T_SADRI TA_SISTEM I" foreign key ("Oznaka drzave", "Poslovni sistem", Sistem)
      references "Sistem ili podsistem" ("Oznaka drzave", "Poslovni sistem", Identifikator)
go

alter table "Sastav drava"
   add constraint "FK_SASTAV D_DRAVA CL_DRAVA" foreign key ("Drava clanica")
      references Drava (Oznaka)
go

alter table "Sastav drava"
   add constraint "FK_SASTAV D_SLOENA D_DRAVA" foreign key ("Sloena drava")
      references Drava (Oznaka)
go

alter table "Sastav regiona"
   add constraint "FK_SASTAV R_REGION U _REGION" foreign key ("Tip clana", "Region clan")
      references Region ("Tip regiona", "Oznaka regiona")
go

alter table "Sastav regiona"
   add constraint "FK_SASTAV R_SASTAVLJE_REGION" foreign key ("Tip sloenog regiona", "Sloeni region")
      references Region ("Tip regiona", "Oznaka regiona")
go

alter table "Sistem ili podsistem"
   add constraint "FK_SISTEM I_RESURSI P_POSLOVNI" foreign key ("Oznaka drzave", "Poslovni sistem")
      references "Poslovni sistem" ("Oznaka drzave", Identifikator)
go

alter table Sistematizacija
   add constraint FK_SISTEMAT_SISTEMATI_POSLOVNI foreign key ("Oznaka drzave", "Poslovni sistem")
      references "Poslovni sistem" ("Oznaka drzave", Identifikator)
go

alter table "Sloena organizaciona jedinica"
   add constraint "FK_SLOENA _MATICNA O_ORGANIZA" foreign key ("Identifikator poslovnog sistema", "Sloena jedinica", "Oznaka drzave")
      references "Organizaciona jedinica" ("Identifikator poslovnog sistema", Oznaka, "Oznaka drzave")
go

alter table "Sloena organizaciona jedinica"
   add constraint "FK_SLOENA _ORGANIZAC_ORGANIZA" foreign key ("Identifikator poslovnog sistema", "Jedinica u sastavu", "Oznaka drzave")
      references "Organizaciona jedinica" ("Identifikator poslovnog sistema", Oznaka, "Oznaka drzave")
go

alter table "Sloeni poslovni sistem"
   add constraint "FK_SLOENI _MATICNI P_POSLOVNI" foreign key ("Oznaka maticne drzave", "Maticni poslovni sistem")
      references "Poslovni sistem" ("Oznaka drzave", Identifikator)
go

alter table "Sloeni poslovni sistem"
   add constraint "FK_SLOENI _SISTEM U _POSLOVNI" foreign key ("Oznaka drzave", "Poslovni sistem clanica")
      references "Poslovni sistem" ("Oznaka drzave", Identifikator)
go

alter table "Sloeni poslovni sistem"
   add constraint "FK_SLOENI _TIPIZACIJ_TIP SLO" foreign key ("Tip sloenog poslovnog sistema")
      references "Tip sloenog poslovnog sistema" (Oznaka)
go

alter table "Stavka maloprodaje"
   add constraint "FK_STAVKA M_LIJEK U P_LIJEK U" foreign key ("Identifikator lijeka", "Identifikator poslovnog sistema", "Identifikator organizacione jedinice", "Oznaka drzave", "Identifikator lijeka u poslovnici")
      references "Lijek u poslovnici" ("Identifikator lijeka", "Identifikator poslovnog sistema", "Identifikator organizacione jedinice", "Oznaka drzave", Identifikator)
go

alter table "Stavka maloprodaje"
   add constraint "FK_STAVKA M_PRODAJA U_PRODAJA" foreign key ("Identifikator prodaje")
      references Prodaja (Identifikator)
go

alter table "Stavka nabavke iz centralnog skladista"
   add constraint "FK_STAVKA N_LIJEK U N_LIJEK U2" foreign key ("Identifikator poslovnog sistema", "Identifikator organizacione jedinice", "Oznaka drzave", "Identifikator lijeka", "Identifikator lijeka u centralnom skladistu")
      references "Lijek u centralnom skladištu" ("Identifikator poslovnog sistema", "Identifikator organizacione jedinice", "Oznaka drzave", "Identifikator lijeka", Identifikator)
go

alter table "Stavka nabavke iz centralnog skladista"
   add constraint "FK_STAVKA N_NABAVKA U_NABAVKA2" foreign key ("Identifikator nabavke")
      references "Nabavka lijeka" (Identifikator)
go

alter table "Stavka nabavke iz poslovnice"
   add constraint "FK_STAVKA N_LIJEK U N_LIJEK U" foreign key ("Identifikator lijeka", "Identifikator poslovnog sistema", "Identifikator organizacione jedinice", "Oznaka drzave", "Identifikator lijeka u poslovnici")
      references "Lijek u poslovnici" ("Identifikator lijeka", "Identifikator poslovnog sistema", "Identifikator organizacione jedinice", "Oznaka drzave", Identifikator)
go

alter table "Stavka nabavke iz poslovnice"
   add constraint "FK_STAVKA N_NABAVKA U_NABAVKA3" foreign key ("Identifikator nabavke")
      references "Nabavka lijeka" (Identifikator)
go

alter table "Stavka nabavke od poslovnog saradnika"
   add constraint "FK_STAVKA N_LIJEK U N_LIJEK PO" foreign key ("Poslovni saradnik", "Identifikator lijeka", "Identifikator lijeka poslovnog saradnika")
      references "Lijek poslovnog saradnika" ("Poslovni saradnik", "Identifikator lijeka", Identifikator)
go

alter table "Stavka nabavke od poslovnog saradnika"
   add constraint "FK_STAVKA N_NABAVKA U_NABAVKA" foreign key ("Identifikator nabavke lijeka")
      references "Nabavka lijeka" (Identifikator)
go

alter table "Stavka veleprodaje"
   add constraint "FK_STAVKA V_LIJEK U P_LIJEK U" foreign key ("Identifikator poslovnog sistema", "Identifikator organizacione jedinice", "Oznaka drzave", "Identifikator lijeka", "Identifikator lijeka u centralnom skladistu")
      references "Lijek u centralnom skladištu" ("Identifikator poslovnog sistema", "Identifikator organizacione jedinice", "Oznaka drzave", "Identifikator lijeka", Identifikator)
go

alter table "Stavka veleprodaje"
   add constraint "FK_STAVKA V_PRODAJA I_PRODAJA" foreign key ("Identifikator prodaje")
      references Prodaja (Identifikator)
go

alter table "Struktura atributa"
   add constraint FK_STRUKTUR_ATRIBUT_ATRIBUT foreign key ("Oznaka drzave", "Poslovni sistem", Atribut)
      references Atribut ("Oznaka drzave", "Poslovni sistem", Identifikator)
go

alter table "Struktura atributa"
   add constraint "FK_STRUKTUR_SADRANI _ATRIBUT" foreign key ("Oznaka drzave", "Poslovni sistem", "Sadrani atribut")
      references Atribut ("Oznaka drzave", "Poslovni sistem", Identifikator)
go

alter table Tabela
   add constraint "FK_TABELA_RESURSI P_POSLOVNI" foreign key ("Oznaka drzave", "Poslovni sistem")
      references "Poslovni sistem" ("Oznaka drzave", Identifikator)
go

alter table "Trajni materijalni resurs"
   add constraint "FK_TRAJNI M_RESURS DO_NABAVKA" foreign key ("Poslovni saradnik", "Oznaka drzave", "Poslovni sistem", "Rb evidencije odgovornog lica", "Identifikator ugovora", "Identifikator nabavke")
      references Nabavka ("Poslovni saradnik", "Oznaka drzave", "Poslovni sistem", "Rb evidencije odgovornog lica", "Identifikator ugovora", Identifikator)
go

alter table "Trajni materijalni resurs"
   add constraint "FK_TRAJNI M_RESURS PR_POSLOVNI" foreign key ("Oznaka drzave", "Poslovni sistem")
      references "Poslovni sistem" ("Oznaka drzave", Identifikator)
go

alter table "Trajni materijalni resurs"
   add constraint "FK_TRAJNI M_TIPIZACIJ_TIP TRAJ" foreign key ("Identifikator tipa trajnog resursa")
      references "Tip trajnog resursa" (Identifikator)
go

alter table Ugovor
   add constraint FK_UGOVOR_ODGOVORAN_REGISTAR foreign key ("Oznaka drzave", "Poslovni sistem", "Odgovoran zaposleni")
      references "Registar zaposlenih" ("Oznaka drzave", "Poslovni sistem", "Redni broj evidencije")
go

alter table Ugovor
   add constraint FK_UGOVOR_POTPISUJE_POSLOVNI foreign key ("Poslovni saradnik")
      references "Poslovni saradnik" (Identifikator)
go

alter table Ugovor
   add constraint "FK_UGOVOR_STATUS UG_STATUS U" foreign key ("Identifikator statusa ugovora")
      references "Status ugovora" (Identifikator)
go

alter table Ugovor
   add constraint "FK_UGOVOR_TIPIZACIJ_TIP UGOV" foreign key ("Identifikator tipa ugovora")
      references "Tip ugovora" (Identifikator)
go

alter table "Školska sprema"
   add constraint "FK_ŠKOLSKA _KOJE ŠKOL_NIVO OBR" foreign key (Stepen, "Nivo obrazovanja")
      references "Nivo obrazovanja" (Stepen, "Nivo obrazovanja")
go

