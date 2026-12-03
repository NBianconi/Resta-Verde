# Resta Verde

**Scarica la versione pronta e leggi la guida: https://www.nbianconi.com/resta-verde/**


Tiene lo stato di Microsoft Teams su **Disponibile** (verde) quando non tocchi il computer per qualche minuto.
Non modifica Teams: simula un'attività invisibile ogni 4 minuti.

## Mac

1. Scarica la cartella `mac/`.
2. Doppio clic su **`Resta Verde.command`** (la prima volta: tasto destro → Apri → Apri, perché non è firmato).
3. Lascia aperta la finestra del Terminale (anche ridotta nel Dock). Per fermarlo: chiudila.

Se Teams diventa giallo lo stesso: Impostazioni di Sistema → Privacy e sicurezza → **Accessibilità** → attiva **Terminale**.

Funzionamento: sposta il cursore di 1 pixel e lo rimette subito al suo posto (non te ne accorgi).
Intervallo personalizzabile: `./resta-verde 120` (secondi).
Ricompilare: `./build.sh` (serve Xcode o i Command Line Tools); produce un eseguibile universale Apple Silicon + Intel.

## Windows

1. Scarica `windows/tieni-verde.bat`.
2. Doppio clic (se compare "PC protetto da Windows": Ulteriori informazioni → Esegui comunque).
3. Lascia aperta la finestra nera. Per fermarlo: chiudila.

Funzionamento: ogni 4 minuti "preme" F15, un tasto che non esiste sulle tastiere e non fa nulla.
Se l'IT ha bloccato PowerShell la finestra si chiude subito e non funziona.

## Limiti

Se lo schermo si blocca o il computer va in stop, Teams va comunque in "Assente".

## Supporta il progetto

Resta Verde è gratis. Se ti è utile: [offrimi un caffè](https://buymeacoffee.com/nbianconi) ☕
