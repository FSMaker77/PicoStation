# PicoStation — fork FSMaker77 (base Schicka Release 2.6)

Fork italiano di [Schicka/PicoStation](https://github.com/Schicka/PicoStation) **Release 2.6**
(Apache-2.0). Contiene firmware RP2040, PicoMenu/PicoPlayer, bootloader SD, strumenti e
documentazione. La documentazione originale (portoghese) resta in `docs/`; qui c'è la guida
rapida in italiano.

## File pronti all'uso (`releases/Fork-2.6-IT/`)

| File | Descrizione |
|---|---|
| `picostation_pico1_PU18_SCEE.uf2` | Firmware per **Raspberry Pi Pico 1 (RP2040)**, PS1 **PU-18**, SCEX **SCEE** (Europa), clock stock. Da copiare in `SD:\UPDATE\` (o flash via BOOTSEL). |
| `config.ini` | Configurazione in **italiano** (`lang=5`), senza `crc32` — da copiare in `SD:\config.ini`. |
| `SHA256SUMS.txt` | Checksum SHA-256 dei file. |

Il firmware è compilato dai sorgenti di questo repository con **Arm GNU Toolchain 13.2.Rel1**
(vedi sotto) e menu `picomenu/picostation-menu.bin` (PicoMenu 2.5.1 SCEE, 639.744 byte).

## Novità del fork

- **Supporto immagini `.iso`**: oltre a `.cue`/`.bin`, il firmware elenca e monta anche i file
  `.iso`, con formato riconosciuto automaticamente:
  - ISO 9660 "solo dati utente" (2048 byte/settore): convertito al volo in settori
    Mode 2 Form 1 da 2352 byte (sync + header MSF + subheader + EDC/ECC);
  - dump grezzo da 2352 byte/settore (inizia con il sync CD): usato così com'è.
  Per le immagini `.iso` i settori di licenza/logo (LBA 0..11) vengono presi dal menu
  incorporato (licenza SCEE), quindi funzionano anche ISO senza licenza su console PAL.

## Aggiornamento da microSD

Guida completa: [`docs/AGGIORNAMENTO_DA_SD_IT.md`](docs/AGGIORNAMENTO_DA_SD_IT.md).

In breve:
1. Copia il file `.uf2` in `SD:\UPDATE\` (un solo file per volta).
2. Accendi la PS1: il bootloader SD scrive il firmware (LED acceso ~2-5 s), verifica e riavvia.
3. Il firmware parte da solo. Se un firmware non parte, rimetti in `UPDATE` quello funzionante.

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

## Differenze rispetto a Schicka Release 2.6

- `picomenu/picostation-menu.bin` sostituito con il menu PicoMenu 2.5.1 **SCEE** autentico
  (639.744 byte, estratto dal pacchetto ufficiale 2.6; quello presente a monte era più
  vecchio, 526.848 byte).
- Documentazione italiana (`README_IT.md`, `docs/AGGIORNAMENTO_DA_SD_IT.md`), configurazione
  italiana di esempio (`sd_template/config.ini`) e script di build (`tools/build_fork_pu18_scee.ps1`).
- Release pronta in `releases/Fork-2.6-IT/`.
- `third_party/RP2040_Pseudo_Atomic` incluso nel repository (niente submodule).

## Crediti e licenza

Codice di base: [Schicka/PicoStation](https://github.com/Schicka/PicoStation) (Apache-2.0),
a sua volta basato su megavolt85/PicoStation, paulocode/picostation, ps1-bare-metal,
FatFS, cueparser, libhelix-mp3 e altri componenti elencati in `LICENSE` e `NOTICE`.
Fork e modifiche: FSMaker77.
