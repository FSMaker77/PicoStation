# Aggiornamento del firmware da microSD

## Come funziona

Nella flash del Raspberry Pi Pico vive un piccolo **bootloader SD** (stage 2 modificato nei
primi 256 byte + stage 3 negli ultimi 64 KB della flash). A ogni accensione a freddo il
bootloader:

1. monta la microSD;
2. guarda in `SD:\UPDATE\` e prende il file `.uf2` valido più recente;
3. se è diverso dal firmware in flash lo scrive (preservando se stesso), verifica e riavvia;
4. se non c'è nulla di nuovo avvia direttamente il firmware.

Il firmware applicativo resta nel layout standard (`0x10000100`), quindi gli aggiornamenti
sono normali UF2 dell'applicazione (quelli prodotti dalla build, per intenderci).

## Aggiornare il firmware

1. Copia il nuovo `.uf2` in `SD:\UPDATE\` (es. `releases/Fork-2.6-IT/picostation_pico1_PU18_SCEE.uf2`).
   Metti un solo file per volta (se ne lasci più di uno viene preso il più recente).
2. Accendi la PS1: per qualche secondo il LED del Pico segnala scrittura e verifica.
3. Il bootloader riavvia: parte il firmware nuovo.

## Ripristino

Se un firmware non parte (schermo fermo, logo PlayStation, ecc.):

1. copia in `SD:\UPDATE\` un firmware funzionante — per esempio
   `releases/Fork-2.6-IT/picostation_pico1_PU18_SCEE.uf2`;
2. accendi la PS1 e lascia fare al bootloader.

Il bootloader non viene mai sovrascritto dagli aggiornamenti.

## Configurazione: `SD:\config.ini`

Il PicoMenu legge `SD:\config.ini` all'avvio (lingua, tema, colori, opzioni di avvio, ecc.).
Un esempio completo in italiano è in `sd_template/config.ini` (lingua: `lang=5`).

> **Attenzione al CRC:** il PicoMenu 2.5.1 controlla il campo `crc32=` del file. Se il file
> contiene `crc32=...` e il valore non corrisponde al contenuto (per esempio dopo una modifica
> fatta a mano), il menu **scarta tutto il file** e usa i default (lingua portoghese). Se
> modifichi il `config.ini` a mano, non aggiungere/ lasciare righe `crc32=` o `rev=`.

## Immagini disco supportate

- `.cue` + `.bin` (settori grezzi da 2352 byte) — formato classico;
- `.iso`: ISO 9660 da 2048 byte/settore (convertito al volo in settori Mode 2 Form 1 da
  2352 byte) oppure dump grezzo da 2352 byte/settore (riconosciuto automaticamente).

## Struttura della microSD

```
SD:\
├─ config.ini          (opzionale, vedi sopra)
├─ UPDATE\             (cartella usata dal bootloader per gli aggiornamenti)
├─ Carterella giochi\  (cartelle con .cue + .bin)
└─ ...
```
