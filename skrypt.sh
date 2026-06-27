# ------------------------- DATA (--date / -d) ------------------------
make_date() {
    date +"%Y-%m-%d"
}}
# ------------------------- LOGI (--logs / -l) ------------------------
make_logs() {
    local count="${1:-100}"
    for ((x = 1; x <= count; x++)); do
        local f="log${x}.txt"
        {
            echo "Nazwa pliku: $f"
            echo "Utworzony przez skrypt: $SCRIPT_NAME"
            echo "Data utworzenia: $(date +"%Y-%m-%d %H:%M:%S")"
        } > "$f"
    done
    echo "Utworzono $count plikow log*.txt"
}
# ------------------------- POMOC (--help / -h) -----------------------
show_help() {
    cat <<EOF
Uzycie: $SCRIPT_NAME [OPCJA] [ARGUMENT]

Dostepne opcje:
  -d, --date            Wyswietla dzisiejsza date
  -l, --logs [N]        Tworzy N plikow logx.txt (x = 1..N, domyslnie 100)
  -e, --error [N]       Tworzy N katalogow errorx z plikiem errorx.txt (domyslnie 100)
      --init            Klonuje repozytorium do biezacego katalogu i dodaje je do PATH
  -h, --help            Wyswietla te pomoc

Przyklady:
  $SCRIPT_NAME --date
  $SCRIPT_NAME --logs           # 100 plikow log*.txt
  $SCRIPT_NAME --logs 30        # 30 plikow log*.txt
  $SCRIPT_NAME -e 30            # 30 katalogow error*/error*.txt
EOF
}
# ------------------------ BLEDY (--error / -e) -----------------------
make_errors() {
    local count="${1:-100}"
    for ((x = 1; x <= count; x++)); do
        local d="error${x}"
        mkdir -p "$d"
        local f="${d}/error${x}.txt"
        {
            echo "Nazwa pliku: error${x}.txt"
            echo "Sciezka: $f"
            echo "Utworzony przez skrypt: $SCRIPT_NAME"
            echo "Data utworzenia: $(date +"%Y-%m-%d %H:%M:%S")"
        } > "$f"
    done
    echo "Utworzono $count katalogow error*/error*.txt"
}

# ------------------------- INIT (--init) -----------------------------
do_init() {
    local url
    url="$(git config --get remote.origin.url 2>/dev/null)"
    if [ -z "$url" ]; then
        echo "Blad: nie znaleziono remote.origin.url." >&2
        echo "Uruchom skrypt wewnatrz sklonowanego repozytorium." >&2
        return 1
    fi
    local dir
    dir="$(basename "$url" .git)"
    git clone "$url" "$dir" || return 1
    export PATH="$PATH:$(cd "$dir" && pwd)"
    echo "Sklonowano repozytorium do: $(pwd)/$dir"
    echo "Katalog dodany do PATH."
    echo "Aby PATH pozostal w biezacej powloce, uruchom: source $SCRIPT_NAME --init"
}
