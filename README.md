# PicoStation — fork FSMaker77 (base Schicka Release 2.6)

Fork italiano di [Schicka/PicoStation](https://github.com/Schicka/PicoStation) **Release 2.6**
(Apache-2.0): emulatore di lettore CD (ODE) open-source per **PlayStation 1 (`PU-8` e `PU-18`)**
basato su **Raspberry Pi Pico (`RP2040`)**, con **PicoMenu** (menu PS1 incorporato),
**PicoPlayer** (lettore MP3/WAV, video FMV/MDEC e SoundScope) e **PicoManager** (gestore
desktop del cartone SD per Windows, Linux e macOS).

> Il README originale di Schicka, in portoghese, è conservato in [README_PT.md](README_PT.md).
> La documentazione completa originale (in portoghese) è in [docs/README.md](docs/README.md).

---

## File pronti all'uso (`releases/Fork-2.6-IT/`)

| File | Descrizione |
|---|---|
| `picostation_pico1_PU18_SCEE.uf2` | Firmware per **Raspberry Pi Pico 1 (RP2040)**, PS1 **PU-18**, SCEX **SCEE** (Europa), clock stock. Da copiare in `SD:\UPDATE\` (o flash via BOOTSEL). |
| `config.ini` | Configurazione in **italiano** (`lang=5`), senza `crc32` — da copiare in `SD:\config.ini`. |
| `SHA256SUMS.txt` | Checksum SHA-256 dei file. |

Ultima release: [github.com/FSMaker77/PicoStation/releases](https://github.com/FSMaker77/PicoStation/releases).

Il firmware è compilato dai sorgenti di questo repository con **Arm GNU Toolchain 13.2.Rel1**
(vedi sotto) e menu `picomenu/picostation-menu.bin` (PicoMenu 2.5.1 SCEE, 639.744 byte).

---

## Novità del fork

- **Supporto immagini `.iso`**: oltre a `.cue`/`.bin`, il firmware elenca e monta anche i file
  `.iso`, con formato riconosciuto automaticamente:
  - ISO 9660 "solo dati utente" (2048 byte/settore): convertito al volo in settori
    Mode 2 Form 1 da 2352 byte (sync + header MSF + subheader + EDC/ECC);
  - dump grezzo da 2352 byte/settore (inizia con il sync CD): usato così com'è.
  Per le immagini `.iso` i settori di licenza/logo (LBA 0..11) vengono presi dal menu
  incorporato (licenza SCEE), quindi funzionano anche ISO senza licenza su console PAL.
- `picomenu/picostation-menu.bin` sostituito con il menu PicoMenu 2.5.1 **SCEE** autentico
  (639.744 byte, estratto dal pacchetto ufficiale 2.6; quello presente a monte era più
  vecchio, 526.848 byte).
- Documentazione italiana (`README.md`, `docs/AGGIORNAMENTO_DA_SD_IT.md`), configurazione
  italiana di esempio (`sd_template/config.ini`) e script di build (`tools/build_fork_pu18_scee.ps1`).
- Release pronta in `releases/Fork-2.6-IT/`.
- `third_party/RP2040_Pseudo_Atomic` incluso nel repository (niente submodule).

---

## Componenti dell'ecosistema

- **PicoStation (firmware RP2040):** emula il bus ottico del PlayStation 1 in tempo reale
  usando i due core e i PIO dell'RP2040, con supporto mainboard `PU-8` e `PU-18`, Overclock (`_OC`),
  regioni `SCEA`/`SCEE`/`SCEI`/`Generic`, giochi multi-traccia CDDA, LibCrypt, decodifica audio
  in tempo reale e telemetria hardware/SD.
  [Documentazione firmware (PT) →](docs/PicoStation-Firmware.md)

- **PicoMenu (menu incorporato PS1):** interfaccia open-source caricata direttamente sul
  PlayStation 1 per sfogliare le cartelle della microSD, mostrare copertine `.cov`, usare
  `Fast Boot` o `Full Boot`, configurare `Overclock` / `EDC` / `Bootsector`, applicare cheat
  GameShark (`.cht`), inviare il GameID ai Memory Card virtuali (`OpenWirelessMC`, `MemCard PRO`,
  `SD2PSX`), consultare la schermata **Informazioni di sistema** (BIOS/CRC32, GPU, Mechacon e
  telemetria RP2040), attivare il **salvaschermo anti-burn-in** e aprire il **PicoPlayer**
  (brani dal SD o video da un'immagine `.cue`).
  [Documentazione PicoMenu (PT) →](docs/PicoMenu.md)

- **PicoPlayer (audio, video FMV/MDEC e SoundScope):** lettore nativo PS1 a **`640×480i`** con
  temi **PlayStation** (scuro PU-20) e **PSone** (chiaro PM-41), riproduce `.mp3` (CBR/VBR fino
  a 320 kbps) e `.wav` da `SD:/PicoPlayer/` con metadati ID3, copertine e **SoundScope** con
  **24 visualizzatori grafici** (`320×240p`), oltre a **video FMV/MDEC in hardware**
  (STR/BS v1–v3, SMJ, Polyphony IKI con GT-ZIP LZSS, container `.HOG`, scanner Raw-Disc, audio
  XA-ADPCM e AKAO SPU-ADPCM 44.1 kHz stereo) in PiP o schermo intero.
  [Documentazione PicoPlayer (PT) →](docs/PicoPlayer.md)

- **PicoManager (app desktop — Windows, Linux e macOS):** strumento grafico per preparare la
  microSD dal computer: formatta la scheda nello standard consigliato (**MBR + allineamento
  4 MiB + exFAT [predefinito] o FAT32 32/64 KB**, anche oltre 32 GB su Windows con elevazione
  su richiesta e rilevamento automatico di `exfatprogs` su Linux), organizza giochi e converte
  copertine `.cov`, importa e converte musica (`.flac`, `.wav`, `.mp3`, `.ogg`, `.m4a`, `.opus`)
  con LAME ad alta fedeltà (`VBR V0`, `320 kbps CBR` o `WAV` senza perdita), genera l'indice
  accelerato `index.pp` con deduplicazione copertine e modifica `config.ini` (tema, opzioni di
  boot predefinite, salvaschermo) e sfondo (`background.raw`).
  [Documentazione PicoManager (PT) →](docs/PicoManager.md)

---

## Cos'è e da dove viene

**PicoStation** sostituisce il lettore CD originale del PlayStation 1 con un **Raspberry Pi Pico**,
permettendo di caricare giochi (`.cue`/`.bin`, e in questo fork anche `.iso`) e audio direttamente
da una microSD alla velocità reale del lettore ottico, mantenendo la console fedele all'hardware
originale.

Questo fork è basato sul lavoro della community PS1:

- **Origine:** [paulocode/picostation](https://github.com/paulocode/picostation)
- **Base firmware e menu:** [Schicka/PicoStation](https://github.com/Schicka/PicoStation) Release 2.6
  (a sua volta basata su [megavolt85/PicoStation](https://github.com/megavolt85/PicoStation) e
  [megavolt85/picostation-menu](https://github.com/megavolt85/picostation-menu))
- **Ecosistema open-source:** `ps1-bare-metal` (spicyjpeg), `FatFS`, `cueparser`, `libhelix-mp3`

---

## Come funziona

Nel PlayStation 1 il microcontrollore del drive (**Mechacon / `HC05`**) comunica con il processore
di segnale del CD (**DSP**) tramite segnali seriali di comando, subcanale **SubQ** (`SCOR`, `SQCK`,
`SQSO`), sensori meccanici (`LMTSW`, sled/focus) e bus dati audio/settori **I2S** (`DATA`, `BCLK`,
`LRCK`).

L'**RP2040** usa i due core e le macchine a stati **PIO** per emulare questo bus in tempo reale:

- **Core 0:** risponde ai comandi del Mechacon, simula la meccanica dello sled, genera il **SubQ**
  (TOC, posizione MSF, LibCrypt) e inietta il segnale di regione (**ModChip `SCEX`**).
- **Core 1:** legge i settori `.bin`/`.cue`/`.iso` (o decodifica MP3/WAV nel PicoPlayer)
  direttamente dalla microSD via **SPI/FatFS**, applica lo *scrambling* CD-ROM e alimenta il bus
  **I2S via DMA**.
- **Menu incorporato (`PicoMenu`):** l'RP2040 presenta inizialmente un disco virtuale contenente il
  menu open-source; quando si sceglie un gioco o si apre il PicoPlayer, PicoStation smonta il menu
  e monta l'immagine selezionata sul SD.

---

## Aggiornamento da microSD

Guida completa: [`docs/AGGIORNAMENTO_DA_SD_IT.md`](docs/AGGIORNAMENTO_DA_SD_IT.md).

In breve:
1. Copia il file `.uf2` in `SD:\UPDATE\` (un solo file per volta).
2. Accendi la PS1: il bootloader SD scrive il firmware (LED acceso ~2-5 s), verifica e riavvia.
3. Il firmware parte da solo. Se un firmware non parte, rimetti in `UPDATE` quello funzionante.

---

## Compilare dai sorgenti — usare Arm GNU 13.2.Rel1

> **Importante:** la release ufficiale 2.6 è compilata con **Arm GNU Toolchain 13.2.Rel1**.
> Con la toolchain 14.2 il firmware compilato **non si avvia** su hardware reale (resta sul
> logo PlayStation). Usa la 13.2.

Prerequisiti: CMake ≥ 3.25, Ninja, Python 3, Pico SDK 2.1.1, `picotool`/`pioasm` 2.1.1,
Arm GNU Toolchain **13.2.Rel1** (`arm-none-eabi-gcc`).

Da PowerShell (Windows):

```powershell
.\tools\build_fork_pu18_scee.ps1
```

oppure a mano:

```powershell
$env:Path = "<toolchain-13.2-bin>;$env:Path"
cmake -S . -B build\picostation_pico1_pu18_scee -G Ninja `
  -DPICO_SDK_PATH=<pico-sdk-2.1.1> `
  -DPICO_BOARD=pico `
  -DPICOSTATION_VARIANT=picostation_pico1 `
  -DPICOSTATION_MAINBOARD=PU18 `
  -DPICOSTATION_OVERCLOCK=OFF `
  -DPICOSTATION_SCEX_REGION=1 `
  -DPICOSTATION_SUBQ_CRC=OFF `
  -DPICOSTATION_EXT_LEDS=OFF `
  -DPICOSTATION_MENU_BIN=picomenu/picostation-menu.bin `
  -DCMAKE_BUILD_TYPE=Release `
  -Dpicotool_DIR=<picotool-dir> -Dpioasm_DIR=<pioasm-dir>
cmake --build build\picostation_pico1_pu18_scee
```

Risultato: `build\picostation_pico1_pu18_scee\picostation_pico1.uf2` → copialo in `SD:\UPDATE\`.

Varianti: `PICOSTATION_MAINBOARD=PU8` per PS1 PU-8; `PICOSTATION_SCEX_REGION` 0=SCEA, 1=SCEE,
2=SCEI, 3=Generic; `PICOSTATION_OVERCLOCK=ON` solo con la modifica di clock del Mechacon.
Vedi `tools/build_release_matrix.sh` per la matrice completa.

---

## Come scegliere il file `.uf2` corretto

Le release complete di Schicka 2.6 forniscono **16 varianti** per Raspberry Pi Pico (`RP2040`):

| Parametro | Opzioni | Quando usarlo |
|---|---|---|
| **Scheda** | `PU8` / `PU18` | Secondo la revisione della scheda madre del PlayStation 1 |
| **Clock** | Standard / `_OC` | Usa `_OC` **solo** se il collegamento clock del Mechacon (`GPIO 3`) è installato |
| **Regione (`SCEX`)** | `SCEA` (USA), `SCEE` (EUR), `SCEI` (JPN), `Generic` | Scegli la regione della **BIOS della console** (o `Generic` se non sei sicuro) |

La release di questo fork include la variante **`picostation_pico1_PU18_SCEE`** (Pico 1, PU-18,
Europa, clock stock). Per le altre varianti vedi la release ufficiale Schicka 2.6 o ricompila
dai sorgenti.

---

## Raccomandazioni importanti (hardware e SD)

La stabilità di qualunque ODE su PS1 dipende molto dalla qualità dell'installazione fisica e
della microSD:

### MicroSD
- **Usa schede originali di buona marca** (es. SanDisk Ultra/Extreme, Samsung EVO/PRO, Kingston
  Canvas Select/Go!). Schede generiche o falsificate hanno picchi di latenza elevati, causando
  blocchi negli FMV, audio spezzettato o mancato montaggio di giochi multi-traccia.
- **Formato consigliato:** **MBR (DOS) + allineamento `4 MiB` + `exFAT` (predefinito) o `FAT32`**
  con cluster da **`32 KB`** (o `64 KB` su schede ≥ 128 GB). **PicoManager 2.5** include il
  pulsante **Format SD** per preparare la scheda automaticamente.
- **Evita la frammentazione eccessiva:** copiare i giochi su una scheda appena formattata
  migliora i tempi di ricerca, soprattutto con molti `.bin` CDDA.

### Saldature, cablaggio ed elettrico (`PU-8` e `PU-18`)
- **Tieni i fili il più corti possibile**, soprattutto per i segnali veloci clock/I2S (`BCLK`,
  `LRCK`, `DATA`), SPI della microSD e `MECHACON_CLK` (`GPIO 3`). Fili lunghi fanno da antenna:
  rumore, errori di lettura o boot instabile.
- **Usa fili sottili adatti (`28–30 AWG` per i segnali, `24–26 AWG` per `3.3V`/`GND`)** e un
  **buon punto di `GND`** vicino alla scheda PS1 e al modulo microSD.
- **Lettore microSD:** preferisci moduli passivi a **3.3V diretto** (senza regolatore 5V→3.3V né
  level shifter in serie, che abbassano la tensione e degradano il segnale SPI).
- **Procedura di banco (obbligatoria):** sulla **PU-8** il rail di standby tiene `~3.54 V` con
  il cavo AC inserito anche a console spenta — **stacca il cavo AC** prima di saldare, misurare
  continuità o collegare USB al Pico. Fai ESD di base, controlla l'orientamento del flat FFC
  ("lato blu in alto" sulla QSB) **prima** di dare tensione e verifica la continuità verso GND
  per escludere corti.
- **Livelli logici (`3,3 V` × `3,5 V`):** l'RP2040 **non tollera 5 V** (con il Pico spento,
  qualunque GPIO sopra `~0,5 V` lo alimenta attraverso le protezioni ESD). USB sul Pico con FFC
  collegato è sicuro solo se la scheda QSB ha un diodo di protezione (`D1 / 1N5819`); nelle
  installazioni *fly-wire* scollega completamente la console prima di usare la USB.
- **Pin sollevati (evitano contese e corti):** **PU-8** — sollevare i pin corrispondenti di
  `IC309` (`44, 63, 66, 69`), rimuovere le 3 resistenze di serie I2S sul retro e la
  resistenza/filtro vicino a `X101`. **PU-18** — sollevare `IC701` (`45, 46, 47, 56, 74, 77, 78,
  80`) e rimuovere la resistenza vicino all'oscillatore da 67,737 MHz.
- **Schede NON supportate:** **PU-16** (`SCPH-5903`) e **dalla PU-20 in poi** (bus interno al
  `CXD1817R`/`CXD2938Q`).
- **Attenzione elettrica obbligatoria (`GPIO 3` / Overclock `_OC`):** non collegare mai il pin
  `GPIO 3` (`MECHACON_CLK`) dell'RP2040 all'`OSC1` dell'`IC304` mentre il segnale originale della
  scheda (`IC701.68` sulla `PU-18` o quarzo `X302` sulla `PU-8`) è ancora connesso. **Attenzione
  al package dell'`IC304`:** sull'HC05 da **52 pin** (`PU-8 LATE` / `PU-18`) `OSC1` è il
  **pin 14**; sull'**EARLY PU-8 da 80 pin** (`MC68HC05L16`) `OSC1` è il **pin 21**.
- **Pulizia post-saldatura:** rimuovi i residui di flussante con alcol isopropilico per evitare
  capacità parassite sui pin di DSP/Mechacon.

---

## Novità della Release 2.6 (base Schicka: `PicoStation 2.6` / `PicoMenu 2.5.1` / `PicoPlayer 2.2` / `PicoManager 2.5`)

- **Modalità natalizia (`Fazer nevar`):** neve a due strati dietro le finestre di dialogo in tutti
  i temi + cappellino di Babbo Natale sul logo `PicoStation`; attiva di default e configurabile in
  **Impostazioni (`△`)**, salvata in `SD:/config.ini`.
- **PicoPlayer 2.2:** pipeline VLC + MDEC sovrapposto, PiP ad alta risoluzione (40 colonne),
  audio SPU-ADPCM pulito, stabilità generale in `640×480i`.
- **PicoMenu 2.5.1 & Firmware 2.6:** uscita pulita dal PicoPlayer verso la lista file, abort
  sicuro sul timeout di quiesce, prefetch ping-pong di copertine/cheat/BG/cfg, `SCEx` open-drain
  sulla `PU-18` e push-pull sulla `PU-8`, menu cheat spento di default.

---

## Crediti e licenza

- **Codice di base:** [Schicka/PicoStation](https://github.com/Schicka/PicoStation) (Apache-2.0),
  a sua volta basato su megavolt85/PicoStation, paulocode/picostation, ps1-bare-metal, FatFS,
  cueparser, libhelix-mp3 e altri componenti elencati in `LICENSE` e `NOTICE`.
- **Fork e modifiche:** FSMaker77.
- **Ringraziamenti (upstream):** Gemmi, megavolt85, paulocode, Rama, Skitchin, Raijin, spicyjpeg,
  Danhans42, NicolasNoble, Maniac Vera e tutta la community PSX.dev.
- **Licenza:** Apache License 2.0 ([LICENSE](LICENSE)).
