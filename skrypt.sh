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
